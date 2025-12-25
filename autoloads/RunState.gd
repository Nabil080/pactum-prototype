#class_name RunState
extends Node

const PACT_SCENE := preload("res://UI/pacts/pact_choice.tscn")

const PACT_CD := 5.0
var time_before_pact := PACT_CD

var time_survived := 0.0
var pacts_taken : Array = []
var is_active := false

func start_run():
	time_survived = 0.0
	pacts_taken.clear()
	is_active = true

func pause_run():
	get_tree().paused = true
	is_active = false

func resume_run():
	get_tree().paused = false
	is_active = true

func _process(delta: float) -> void:
	if not is_active: return
	time_survived += delta
	time_before_pact -= delta
	if time_before_pact < 0:
		_show_pact()
		time_before_pact = PACT_CD


func _show_pact():
	print("\n======= PACT ROLL =======")
	pause_run()
	var pact_scene := PACT_SCENE.instantiate() as PactChoice
	add_child(pact_scene)
	

func add_pact(pact: Pact):
	pacts_taken.append(pact)
	EffectManager.add_effect(pact.good)
	EffectManager.add_effect(pact.bad)
