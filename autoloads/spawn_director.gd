extends Node

# Spawn settings per enemy type. Pacts can change them during a run,
# EnemySpawner reads them every frame.

var spawn_data := {}


func _ready() -> void:
	reset()


func reset() -> void:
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
