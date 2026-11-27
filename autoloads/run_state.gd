extends Node

signal kills_changed(kills: int)
signal lives_changed(lives: int)
signal time_changed(time: float)
signal pact_time_changed(time: float)

const PACT_SCENE := preload("res://ui/pacts/pact_choice.tscn")
const PACT_COOLDOWN := 15.0
const STARTING_LIVES := 3

var time_before_pact := PACT_COOLDOWN: set = _set_time_before_pact
var time_survived := 0.0: set = _set_time_survived
var enemies_killed := 0: set = _set_enemies_killed
var lives_left := STARTING_LIVES: set = _set_lives_left
var pacts_taken: Array[Pact] = []
var is_active := false


func start_run() -> void:
	# A pact screen can still be open if the run restarted on the same frame.
	for pact_screen in get_children():
		pact_screen.queue_free()
	get_tree().paused = false
	time_survived = 0.0
	time_before_pact = PACT_COOLDOWN
	enemies_killed = 0
	lives_left = STARTING_LIVES
	pacts_taken.clear()
	is_active = true


func pause_run() -> void:
	get_tree().paused = true
	is_active = false


func resume_run() -> void:
	get_tree().paused = false
	is_active = true


func _process(delta: float) -> void:
	if not is_active:
		return
	time_survived += delta
	time_before_pact -= delta
	if time_before_pact < 0:
		_show_pact()
		time_before_pact = PACT_COOLDOWN


func _show_pact() -> void:
	pause_run()
	add_child(PACT_SCENE.instantiate())


func add_pact(pact: Pact) -> void:
	pacts_taken.append(pact)
	EffectManager.add_effect(pact.good)
	EffectManager.add_effect(pact.bad)


func _set_enemies_killed(value: int) -> void:
	enemies_killed = value
	kills_changed.emit(value)


func _set_lives_left(value: int) -> void:
	lives_left = value
	lives_changed.emit(value)


func _set_time_survived(value: float) -> void:
	time_survived = value
	time_changed.emit(value)


func _set_time_before_pact(value: float) -> void:
	time_before_pact = value
	pact_time_changed.emit(value)
