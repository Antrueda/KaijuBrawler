class_name KaijuMutation
extends Resource

enum EffectType {
	BOOST_KNOCKBACK,
	BUILDING_DEMOLISHER,
	EXPLOSIVE_THROWS,
	PARRY_SHOCKWAVE,
	SUPER_ARMOR_WEIGHT
}

@export var mutation_id: StringName = &"explosive_throws"
@export var title: String = "Lanzamientos Explosivos"
@export_multiline var description: String = "Los lanzamientos y proyectiles detonan en area."
@export var effect_type: EffectType = EffectType.EXPLOSIVE_THROWS
@export var magnitude: float = 2.5
