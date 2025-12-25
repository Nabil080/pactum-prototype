#class_name Globals
extends Node

var player : Player

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("quit"):
		get_tree().quit()
	if event.is_action_pressed("restart"):
		get_tree().reload_current_scene()
		RunState.start_run()
		SpawnDirector.reset()
		StatsDirector.reset()
		
