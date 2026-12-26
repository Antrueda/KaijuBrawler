class_name KaijuCharacter
extends CharacterBody3D

signal damage_percent_changed(new_percent: float)
signal combat_state_changed(new_state: CombatState)

enum CombatState {
	NORMAL,
	PARRYING,
	SHIELDING,
	SHIELD_BROKEN,
	DODGING,
	HITSTUN,
	LAUNCHED,
	GRABBED,
	HANGING_ON_LEDGE
}

@export var species: KaijuSpecies
@export var is_player_controlled: bool = false
@export var shield_mesh: MeshInstance3D

var combat_state: CombatState = CombatState.NORMAL
var damage_percent: float = 0.0
var weight: float = 100.0
var walk_speed: float = 10.0
var jump_velocity: float = 13.0
var shield_health: float = 100.0
var max_shield_health: float = 100.0
var can_air_dodge: bool = true
var is_invulnerable: bool = false
var last_attacker: Node3D = null

var _state_timer: float = 0.0
var _guard_held: bool = false
var _parry_to_shield_timer: float = 0.0
var _gravity: float = ProjectSettings.get_setting("physics/3d/default_gravity") * 2.2

func _ready() -> void:
	if species:
		weight = species.base_weight
		walk_speed = species.walk_speed
		jump_velocity = species.jump_velocity
	if shield_mesh:
		shield_mesh.visible = false

func _physics_process(delta: float) -> void:
	if _state_timer > 0.0:
		_state_timer -= delta
		if _state_timer <= 0.0:
			_on_state_timer_expired()

	if _guard_held and combat_state == CombatState.PARRYING:
		_parry_to_shield_timer -= delta
		if _parry_to_shield_timer <= 0.0 and is_on_floor():
			_set_state(CombatState.SHIELDING)

	_update_shield(delta)

	if not is_on_floor() and combat_state != CombatState.HANGING_ON_LEDGE:
		velocity.y -= _gravity * delta
	elif is_on_floor():
		can_air_dodge = true
		if combat_state == CombatState.LAUNCHED:
			_set_state(CombatState.NORMAL)

	if is_player_controlled:
		_handle_player_input(delta)

	move_and_slide()

func _handle_player_input(_delta: float) -> void:
	if Input.is_action_just_pressed("guard"):
		_guard_held = true
		if is_on_floor() and combat_state == CombatState.NORMAL and shield_health >= 15.0:
			_set_state(CombatState.PARRYING)
			_state_timer = 0.18
			_parry_to_shield_timer = 0.18
	elif Input.is_action_just_released("guard"):
		_guard_held = false
		if combat_state == CombatState.SHIELDING:
			_set_state(CombatState.NORMAL)

	if Input.is_action_just_pressed("dodge") and combat_state == CombatState.NORMAL:
		_perform_dodge()

	if Input.is_action_just_pressed("attack_normal") and combat_state == CombatState.NORMAL:
		_perform_melee_attack()

	if combat_state in [CombatState.NORMAL, CombatState.DODGING]:
		var input_dir: Vector2 = Input.get_vector("move_left", "move_right", "move_forward", "move_back")
		var dir: Vector3 = Vector3(input_dir.x, 0.0, input_dir.y).normalized()
		if dir != Vector3.ZERO:
			velocity.x = lerp(velocity.x, dir.x * walk_speed, 0.25)
			velocity.z = lerp(velocity.z, dir.z * walk_speed, 0.25)
			rotation.y = lerp_angle(rotation.y, atan2(dir.x, dir.z), 0.2)
		elif combat_state == CombatState.NORMAL:
			velocity.x = move_toward(velocity.x, 0.0, walk_speed * 0.2)
			velocity.z = move_toward(velocity.z, 0.0, walk_speed * 0.2)

		if Input.is_action_just_pressed("jump") and is_on_floor():
			velocity.y = jump_velocity

func _perform_dodge() -> void:
	if not is_on_floor() and not can_air_dodge:
		return
	if not is_on_floor():
		can_air_dodge = false
	_set_state(CombatState.DODGING)
	is_invulnerable = true
	_state_timer = 0.28
	var forward: Vector3 = global_transform.basis.z.normalized()
	velocity += forward * 14.0

func _perform_melee_attack() -> void:
	var attack_pos: Vector3 = global_position + global_transform.basis.z * 2.2
	var space_state := get_world_3d().direct_space_state
	var shape := SphereShape3D.new()
	shape.radius = 2.0
	var params := PhysicsShapeQueryParameters3D.new()
	params.shape = shape
	params.transform = Transform3D(Basis.IDENTITY, attack_pos)
	params.exclude = [self]
	var hits := space_state.intersect_shape(params, 8)
	for hit in hits:
		var collider: Node = hit.collider
		if collider is KaijuCharacter and collider != self:
			var launch_dir: Vector3 = ((collider.global_position - global_position).normalized() * 0.8 + Vector3.UP * 0.6).normalized()
			collider.apply_kaiju_hit(12.0, 12.0, 0.9, launch_dir, self)
		elif collider.has_method("damage_floor"):
			collider.damage_floor(25.0)

func apply_kaiju_hit(damage: float, base_kb: float, kb_scaling: float, direction: Vector3, attacker: Node3D = null) -> void:
	if is_invulnerable or damage <= 0.0:
		return
	if combat_state == CombatState.PARRYING:
		return
	if combat_state == CombatState.SHIELDING:
		shield_health = max(0.0, shield_health - damage * 1.25)
		if shield_health <= 0.0:
			_trigger_shield_break()
		return

	last_attacker = attacker
	damage_percent = clamp(damage_percent + damage, 0.0, 999.0)
	damage_percent_changed.emit(damage_percent)

	var weight_factor: float = 200.0 / (weight + 100.0)
	var percent_scale: float = (damage_percent / 10.0) + ((damage_percent * damage) / 20.0)
	var kb_speed: float = (base_kb + percent_scale * kb_scaling * 0.14) * weight_factor

	velocity = direction.normalized() * kb_speed
	_set_state(CombatState.LAUNCHED if kb_speed >= 15.0 else CombatState.HITSTUN)
	_state_timer = clamp(kb_speed / 35.0, 0.18, 0.85)

	if kb_speed >= 26.0:
		KillCamManager.trigger_kill_cam(global_position)

func _trigger_shield_break() -> void:
	shield_health = 0.0
	_guard_held = false
	_set_state(CombatState.SHIELD_BROKEN)
	_state_timer = 3.5
	velocity.y = 14.0

func _update_shield(delta: float) -> void:
	if combat_state == CombatState.SHIELDING:
		shield_health = max(0.0, shield_health - 11.0 * delta)
		if shield_health <= 0.0:
			_trigger_shield_break()
	elif combat_state != CombatState.SHIELD_BROKEN:
		shield_health = min(max_shield_health, shield_health + 14.0 * delta)

	if shield_mesh:
		shield_mesh.visible = (combat_state == CombatState.SHIELDING)
		var ratio: float = clamp(shield_health / max_shield_health, 0.0, 1.0)
		shield_mesh.scale = Vector3.ONE * lerp(0.55, 2.2, ratio)

func _on_state_timer_expired() -> void:
	is_invulnerable = false
	if combat_state == CombatState.SHIELD_BROKEN:
		shield_health = max_shield_health * 0.5
	if combat_state != CombatState.SHIELDING:
		_set_state(CombatState.NORMAL)

func _set_state(new_state: CombatState) -> void:
	combat_state = new_state
	combat_state_changed.emit(new_state)
