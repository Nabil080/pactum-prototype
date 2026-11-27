class_name MultiplierEffect
extends Effect

@export var character: StatsDirector.Characters
@export var key: StatsDirector.MultiplierKeys
@export var multiplier := 1.0


func apply() -> void:
	super.apply()
	StatsDirector.multipliers[character][key] *= multiplier


func remove() -> void:
	StatsDirector.multipliers[character][key] /= multiplier
