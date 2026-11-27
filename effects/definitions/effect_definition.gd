class_name EffectDefinition
extends Resource

@export var name: String
## For example "+{value}% damage".
@export var description_template: String
@export var effect_type: Effect.EffectType
@export var target: StatsDirector.Characters
@export var is_multiplier := true

@export_group("Multiplier")
@export var multiplier_key: StatsDirector.MultiplierKeys

@export_group("Spawn")
@export var spawn_field: String

@export_group("Constraints")
@export var requires_enemy_enabled := false
