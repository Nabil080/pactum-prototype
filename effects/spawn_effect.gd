class_name SpawnEffect
extends Effect

@export var character : StatsDirector.Characters
@export var field : String
@export var value : Variant

var _previous_value

func apply():
	super.apply()
	_previous_value = SpawnDirector.spawn_data[character][field]
	SpawnDirector.spawn_data[character][field] = value
	SpawnDirector.pretty_print()

func remove():
	SpawnDirector.spawn_data[character][field] = _previous_value
	SpawnDirector.pretty_print()
