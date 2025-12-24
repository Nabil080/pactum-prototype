#class_name EffectManager
extends Node

var active_effects : Array[Effect] = []

func reset():
	active_effects.clear()

func add_effect(effect: Effect):
	effect.apply()

	if effect.duration_type == Effect.DurationType.TEMPORARY:
		active_effects.append(effect)

func _process(delta: float) -> void:
	for effect in active_effects.duplicate():
		effect.tick(delta)
		if effect.time_left <= 0:
			active_effects.erase(effect)

func pretty_print():
	print(active_effects)
