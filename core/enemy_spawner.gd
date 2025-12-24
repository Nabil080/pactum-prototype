class_name EnemySpawner
extends Node

@export var spawn_margin := 32.0 # distance outside camera

var _timers := {}
@export var enemy_scenes := {
	StatsDirector.Characters.LOST_SOUL: preload("res://characters/enemies/lost soul/lost_soul.tscn"),
	StatsDirector.Characters.HELL_HOUND: preload("res://characters/enemies/lost soul/lost_soul.tscn"),
	StatsDirector.Characters.DEMON: preload("res://characters/enemies/lost soul/lost_soul.tscn"),
}


func _ready() -> void:
	_reset_timers()

func _process(delta: float) -> void:
	if Globals.player == null:
		return

	for character in SpawnDirector.spawn_data.keys():
		var data = SpawnDirector.spawn_data[character]

		if not data["enabled"]:
			continue

		_timers[character] -= delta

		if _timers[character] <= 0.0:
			_spawn_enemy(character, data["count"])
			_timers[character] = _get_effective_interval(character)


func _reset_timers():
	_timers.clear()
	for character in SpawnDirector.spawn_data.keys():
		_timers[character] = SpawnDirector.spawn_data[character]["base_interval"]


func _get_effective_interval(character) -> float:
	var base = SpawnDirector.spawn_data[character]["base_interval"]
	var rate = StatsDirector.multipliers[character].get(
		StatsDirector.MultiplierKeys.SPAWN_RATE,
		1.0
	)
	return base / rate

func _get_spawn_position() -> Vector2:
	var camera := Globals.player.get_node("ZoomingCamera2D") as Camera2D
	assert(camera)

	# --- Camera & viewport data ---
	var viewport := camera.get_viewport()
	var viewport_size := viewport.get_visible_rect().size
	var zoom := camera.zoom
	var center := camera.global_position

	# --- Visible world half extents ---
	var half_width := (viewport_size.x / zoom.x) * 0.5
	var half_height := (viewport_size.y / zoom.y) * 0.5

	# --- Choose a side ---
	var side := randi() % 4
	var x := 0.0
	var y := 0.0

	match side:
		0: # Top
			x = randf_range(-half_width, half_width)
			y = -half_height - spawn_margin

		1: # Bottom
			x = randf_range(-half_width, half_width)
			y = half_height + spawn_margin

		2: # Left
			x = -half_width - spawn_margin
			y = randf_range(-half_height, half_height)

		3: # Right
			x = half_width + spawn_margin
			y = randf_range(-half_height, half_height)

	return center + Vector2(x, y)




func _spawn_enemy(character, count: int):
	var scene = enemy_scenes.get(character)
	if scene == null:
		push_error("No scene for character: " + str(character))
		return

	for i in count:
		var enemy = scene.instantiate()
		enemy.global_position = _get_spawn_position()
		add_child(enemy)
