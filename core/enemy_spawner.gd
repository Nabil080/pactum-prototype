class_name EnemySpawner
extends Node

## Distance outside the camera view where enemies appear.
@export var spawn_margin := 32.0
# Only the lost soul exists for now, the other types reuse its scene.
@export var enemy_scenes := {
	StatsDirector.Characters.LOST_SOUL: preload("res://characters/enemies/lost_soul/lost_soul.tscn"),
	StatsDirector.Characters.HELL_HOUND: preload("res://characters/enemies/lost_soul/lost_soul.tscn"),
	StatsDirector.Characters.DEMON: preload("res://characters/enemies/lost_soul/lost_soul.tscn"),
}

var _timers := {}


func _ready() -> void:
	for character in SpawnDirector.spawn_data.keys():
		_timers[character] = SpawnDirector.spawn_data[character]["base_interval"]


func _process(delta: float) -> void:
	if Globals.player == null:
		return

	for character in SpawnDirector.spawn_data.keys():
		var data: Dictionary = SpawnDirector.spawn_data[character]
		if not data["enabled"]:
			continue

		_timers[character] -= delta
		if _timers[character] <= 0.0:
			_spawn_enemy(character, data["count"])
			_timers[character] = _get_effective_interval(character)


func _get_effective_interval(character: StatsDirector.Characters) -> float:
	var base: float = SpawnDirector.spawn_data[character]["base_interval"]
	var rate: float = StatsDirector.multipliers[character].get(StatsDirector.MultiplierKeys.SPAWN_RATE, 1.0)
	return base / rate


# Picks a random point just outside one of the four edges of the camera view.
func _get_spawn_position() -> Vector2:
	var camera := Globals.player.get_node("ZoomingCamera2D") as Camera2D
	assert(camera)

	var viewport_size := camera.get_viewport().get_visible_rect().size
	var half_width := (viewport_size.x / camera.zoom.x) * 0.5
	var half_height := (viewport_size.y / camera.zoom.y) * 0.5

	var offset := Vector2.ZERO
	match randi() % 4:
		0: # Top
			offset = Vector2(randf_range(-half_width, half_width), -half_height - spawn_margin)
		1: # Bottom
			offset = Vector2(randf_range(-half_width, half_width), half_height + spawn_margin)
		2: # Left
			offset = Vector2(-half_width - spawn_margin, randf_range(-half_height, half_height))
		3: # Right
			offset = Vector2(half_width + spawn_margin, randf_range(-half_height, half_height))
	return camera.global_position + offset


func _spawn_enemy(character: StatsDirector.Characters, count: int) -> void:
	var scene: PackedScene = enemy_scenes.get(character)
	if scene == null:
		push_error("No scene for character: " + str(character))
		return

	for i in count:
		var enemy := scene.instantiate() as Node2D
		enemy.global_position = _get_spawn_position()
		add_child(enemy)
