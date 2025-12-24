class_name MultiplierEffect
extends Effect

@export var character : StatsDirector.Characters
@export var key : StatsDirector.MultiplierKeys
@export var multiplier := 1.0

func apply():
	super.apply()
	StatsDirector.multipliers[character][key] *= multiplier
	StatsDirector.pretty_print()

func remove():
	StatsDirector.multipliers[character][key] /= multiplier
	StatsDirector.pretty_print()
