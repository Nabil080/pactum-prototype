class_name EffectDefinition
extends Resource

@export var name : String
@export var description_template : String
# Example: "+{value}% damage"

@export var effect_type : Effect.EffectType
#@export var duration_type : Effect.DurationType

@export var is_multiplier := true

# Multiplier-specific
@export var multiplier_key : StatsDirector.MultiplierKeys
@export var target : StatsDirector.Characters

# Spawn-specific
@export var spawn_field : String

# Constraints
@export var requires_enemy_enabled := false
