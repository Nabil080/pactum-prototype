extends Node

# Permanent effects are applied once and forgotten. Temporary ones are kept
# here so they can be removed when their time runs out.

var active_effects: Array[Effect] = []


func reset() -> void:
	active_effects.clear()


func add_effect(effect: Effect) -> void:
	effect.apply()
	if effect.duration_type == Effect.DurationType.TEMPORARY:
		active_effects.append(effect)


func _process(delta: float) -> void:
	for effect in active_effects.duplicate():
		effect.tick(delta)
		if effect.time_left <= 0:
			active_effects.erase(effect)
