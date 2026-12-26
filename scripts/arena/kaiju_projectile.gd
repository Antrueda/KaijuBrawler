class_name KaijuProjectile
extends Area3D

@export var speed: float = 24.0
@export var damage: float = 12.0
@export var knockback: float = 13.0
var direction: Vector3 = Vector3.FORWARD
var shooter: Node3D = null
var deflect_count: int = 0

func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _physics_process(delta: float) -> void:
	global_position += direction.normalized() * speed * delta

func deflect(new_shooter: Node3D) -> void:
	if deflect_count >= 5:
		return
	deflect_count += 1
	shooter = new_shooter
	direction = -direction
	speed *= 1.6
	damage *= 1.5

func _on_body_entered(body: Node3D) -> void:
	if body == shooter:
		return
	if body is KaijuCharacter:
		if body.combat_state == KaijuCharacter.CombatState.PARRYING:
			deflect(body)
			return
		var smash_percentage: float = (damage * speed) / 150.0
		
		body.apply_kaiju_hit(damage, knockback, 0.9, (direction + Vector3.UP * 0.4).normalized(), shooter, smash_percentage)
		queue_free()
