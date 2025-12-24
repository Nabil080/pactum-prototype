extends Node2D

var pending_pact = null

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("quit"):
		get_tree().quit()
	if event.is_action_pressed("restart"):
		get_tree().reload_current_scene()
		RunState.start_run()
		SpawnDirector.reset()
		StatsDirector.reset()
	if event.is_action_pressed("debug_e"):
		debug()
	if event.is_action_pressed("debug_a"):
		accept_pact(pending_pact)
		

func debug():
	print("\n======= DEBUG PACT ROLL =======")

	var definitions := EffectDefinitions.definitions

	pending_pact = EffectFactory.roll_pact(definitions)

	print("\n[PACT OFFER]")
	pending_pact.good.print_self()
	pending_pact.bad.print_self()

	# OPTIONAL: uncomment to auto-apply for stress testing
	# EffectManager.add_effect(good)
	# EffectManager.add_effect(bad)

	print("Press SPACE to seal the pact.")
	print("\n==============================\n")

func accept_pact(pact):
	if pact == null:
		print("[PACT] No pact to accept.")
		return

	print("\n[PACT ACCEPTED]")
	EffectManager.add_effect(pact.good)
	EffectManager.add_effect(pact.bad)

	StatsDirector.pretty_print()
	SpawnDirector.pretty_print()

	print("==============================\n")
