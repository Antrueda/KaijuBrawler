extends Area3D

func _ready() -> void:
	body_exited.connect(_on_body_exited)

func _on_body_exited(body: Node3D) -> void:
	if body is KaijuCharacter:
		body.global_position = Vector3(0.0, 5.0, 0.0)
		body.velocity = Vector3.ZERO
		body.damage_percent = 0.0
		body.damage_percent_changed.emit(0.0)
