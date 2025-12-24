#class_name EffectFactory
extends Node

func roll_percentage(is_temporary: bool) -> float:
	# 0.05 → 1.0
	var bias := 0.6 if is_temporary else 1.2
	var roll := pow(randf(), bias)
	return lerp(0.05, 1.0, roll)


func _is_definition_valid(def: EffectDefinition) -> bool:
	if def.requires_enemy_enabled:
		if not SpawnDirector.spawn_data.has(def.target):
			return false
		if not SpawnDirector.spawn_data[def.target]["enabled"]:
			return false
	return true


func roll_effect(
	definitions: Array[EffectDefinition],
	type: Effect.EffectType
) -> Effect:
	var candidates := []

	for def in definitions:
		if def.effect_type != type:
			continue
		if not _is_definition_valid(def):
			continue
		candidates.append(def)

	assert(candidates.size() > 0)

	var def := candidates.pick_random() as EffectDefinition
	return _instantiate_effect(def)


func _instantiate_effect(def: EffectDefinition) -> Effect:
	var is_temp := def.duration_type == Effect.DurationType.TEMPORARY
	var value := roll_percentage(is_temp)

	if def.is_multiplier:
		return _make_multiplier_effect(def, value)
	else:
		return _make_spawn_effect(def, value)


func _make_multiplier_effect(def: EffectDefinition, value: float) -> MultiplierEffect:
	var is_temp := def.duration_type == Effect.DurationType.TEMPORARY
	var effect := MultiplierEffect.new()

	effect.name = def.name
	effect.effect_type = def.effect_type
	effect.duration_type = def.duration_type
	effect.duration = randf_range(10.0, 30.0) if is_temp else 0.0

	effect.character = def.target
	effect.key = def.multiplier_key

	# Bad effects invert for player buffs / enemy nerfs
	var is_player := def.target == StatsDirector.Characters.PLAYER
	var should_increase := (
		def.effect_type == Effect.EffectType.GOOD and is_player
	) or (
		def.effect_type == Effect.EffectType.BAD and not is_player
	)

	effect.multiplier = 1.0 + (value if should_increase else -value)

	effect.description = def.description_template \
		.replace("{value}", str(int(value * 100)))

	return effect

func _make_spawn_effect(def: EffectDefinition, value: float) -> SpawnEffect:
	var effect := SpawnEffect.new()

	effect.name = def.name
	effect.effect_type = def.effect_type
	effect.duration_type = def.duration_type

	# Duration handling
	if def.duration_type == Effect.DurationType.TEMPORARY:
		effect.duration = randf_range(10.0, 30.0)
	else:
		effect.duration = 0.0

	effect.character = def.target
	effect.field = def.spawn_field

	# Decide value based on field type
	var base_value = SpawnDirector.spawn_data[def.target][def.spawn_field]

	var final_value

	match def.spawn_field:
		"enabled":
			# BAD = enable enemies, GOOD = disable (rare but allowed)
			final_value = def.effect_type == Effect.EffectType.BAD

		"count":
			# Increase or decrease count
			var delta := int(round(lerp(1, 5, value)))
			final_value = (
				base_value + delta
				if def.effect_type == Effect.EffectType.BAD
				else max(1, base_value - delta)
			)

		"base_interval":
			# Lower interval = more dangerous
			var factor := lerpf(0.9, 0.4, value)
			final_value = (
				base_value * factor
				if def.effect_type == Effect.EffectType.BAD
				else base_value / factor
			)

		_:
			push_error("Unknown spawn field: " + def.spawn_field)
			final_value = base_value

	effect.value = final_value

	effect.description = def.description_template \
		.replace("{value}", str(int(value * 100)))

	return effect


func roll_pact(definitions: Array[EffectDefinition]) -> Dictionary:
	return {
		"good": roll_effect(definitions, Effect.EffectType.GOOD),
		"bad": roll_effect(definitions, Effect.EffectType.BAD)
	}


func make_custom_pact(good: Effect, bad: Effect) -> Dictionary:
	return {
		"good": good,
		"bad": bad
	}
