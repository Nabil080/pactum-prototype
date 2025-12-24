extends Node2D


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("quit"):
		get_tree().quit()
	if event.is_action_pressed("restart"):
		get_tree().reload_current_scene()
		RunState.start_run()
		SpawnDirector.reset()
		StatsDirector.reset()
	if event.is_action_pressed("debug"):
		debug()
		

func debug():
	var effect := MultiplierEffect.new()
	effect.name = "Frailty"
	effect.description = "+20% damage taken"
	effect.effect_type = Effect.EffectType.BAD
	effect.duration_type = Effect.DurationType.PERMANENT
	effect.character = StatsDirector.Characters.PLAYER
	effect.key = StatsDirector.MultiplierKeys.DAMAGE_TAKEN
	effect.multiplier = 1.2

	EffectManager.add_effect(effect)

	
