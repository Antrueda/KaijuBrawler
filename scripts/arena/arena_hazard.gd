extends StaticBody3D

@export var blast_radius: float = 8.0
@export var blast_damage: float = 22.0
var health: float = 25.0

func damage_floor(amount: float) -> void:
	health -= amount
	if health <= 0.0:
		_detonate()

func _detonate() -> void:
	var space_state := get_world_3d().direct_space_state
	var shape := SphereShape3D.new()
	shape.radius = blast_radius
	var params := PhysicsShapeQueryParameters3D.new()
	params.shape = shape
	params.transform = global_transform
	params.exclude = [self]
	for hit in space_state.intersect_shape(params, 16):
		if hit.collider is KaijuCharacter:
			var dir: Vector3 = ((hit.collider.global_position - global_position).normalized() * 0.8 + Vector3.UP * 0.6).normalized()
			hit.collider.apply_kaiju_hit(blast_damage, 20.0, 1.2, dir, self)
	queue_free()
