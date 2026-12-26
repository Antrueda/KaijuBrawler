extends StaticBody3D

@export var max_health: float = 100.0
var health: float = 100.0

func _ready() -> void:
	health = max_health

func damage_floor(amount: float) -> void:
	health -= amount
	if health <= 0.0:
		queue_free()
