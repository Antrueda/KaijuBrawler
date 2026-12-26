extends Node

signal kill_cam_state_changed(is_active: bool, impact_position: Vector3)

var is_active: bool = false
var slow_mo_scale: float = 0.16
var real_duration: float = 0.68
var _elapsed_real: float = 0.0

func trigger_kill_cam(impact_position: Vector3) -> void:
	if is_active:
		return
	is_active = true
	_elapsed_real = 0.0
	Engine.time_scale = slow_mo_scale
	kill_cam_state_changed.emit(true, impact_position)

func _process(delta: float) -> void:
	if not is_active:
		return
	var unscaled_delta: float = delta / max(Engine.time_scale, 0.001)
	_elapsed_real += unscaled_delta

	var blend_start: float = real_duration * 0.75
	if _elapsed_real >= blend_start:
		var t: float = clamp((_elapsed_real - blend_start) / (real_duration - blend_start), 0.0, 1.0)
		Engine.time_scale = lerp(slow_mo_scale, 1.0, t)

	if _elapsed_real >= real_duration:
		is_active = false
		Engine.time_scale = 1.0
		kill_cam_state_changed.emit(false, Vector3.ZERO)
