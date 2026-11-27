extends Node

var player: Player


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("quit"):
		get_tree().quit()
	if event.is_action_pressed("restart"):
		restart()


func restart() -> void:
	get_tree().reload_current_scene()
	SpawnDirector.reset()
	StatsDirector.reset()
	EffectManager.reset()
