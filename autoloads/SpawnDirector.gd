#Class_name SpawnDirector
extends Node

var spawn_data := {}

func _ready() -> void:
	reset()

###### BASE VALUE

func reset():
	spawn_data = {
		StatsDirector.Characters.LOST_SOUL: {
			"enabled": true,
			"base_interval": 1.0,
			"count": 1,
		},
		StatsDirector.Characters.HELL_HOUND: {
			"enabled": false,
			"base_interval": 4.0,
			"count": 1,
		},
		StatsDirector.Characters.DEMON: {
			"enabled": false,
			"base_interval": 8.0,
			"count": 1,
		},
	}
	pretty_print()


##### PRINT UTILS

func pretty_print():
	print("\n===== SpawnDirector =====")

	var character_names := StatsDirector.Characters.keys()

	for character in spawn_data.keys():
		print("\n", character_names[character], ":")

		var data : Dictionary = spawn_data[character]
		for key in data.keys():
			print(
				"  ",
				key,
				": ",
				data[key]
			)

	print("\n=========================\n")
