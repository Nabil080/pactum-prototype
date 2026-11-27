extends Node

# Turns effect definitions into rolled effects with a random strength and duration.

const TEMPORARY_CHANCE := 0.25


func roll_pact(definitions: Array[EffectDefinition] = EffectDefinitions.definitions) -> Pact:
	var pact := Pact.new()
	pact.good = roll_effect(definitions, Effect.EffectType.GOOD)
	pact.bad = roll_effect(definitions, Effect.EffectType.BAD)
	return pact


func roll_effect(definitions: Array[EffectDefinition], type: Effect.EffectType) -> Effect:
	var candidates: Array[EffectDefinition] = []
	for definition in definitions:
		if definition.effect_type == type and _is_definition_valid(definition):
			candidates.append(definition)

	assert(candidates.size() > 0)
	return _instantiate_effect(candidates.pick_random())


# Returns a value between 5% and 100%. Temporary effects lean towards strong
# values, permanent ones towards weak values.
func roll_percentage(is_temporary: bool) -> float:
	var bias := 0.5 if is_temporary else 2.0
	var roll := pow(randf(), bias)
	return lerp(0.05, 1.0, roll)


func _is_definition_valid(definition: EffectDefinition) -> bool:
	if not definition.requires_enemy_enabled:
		return true
	if not SpawnDirector.spawn_data.has(definition.target):
		return false
	return SpawnDirector.spawn_data[definition.target]["enabled"]


func _instantiate_effect(definition: EffectDefinition) -> Effect:
	var is_temporary := randf() < TEMPORARY_CHANCE
	var value := roll_percentage(is_temporary)
	var effect: Effect
	if definition.is_multiplier:
		effect = _make_multiplier_effect(definition, value)
	else:
		effect = _make_spawn_effect(definition, value)

	effect.name = definition.name
	effect.effect_type = definition.effect_type
	effect.duration_type = Effect.DurationType.TEMPORARY if is_temporary else Effect.DurationType.PERMANENT
	effect.duration = randf_range(10.0, 30.0) if is_temporary else 0.0
	effect.description = definition.description_template.replace("{value}", str(int(value * 100)))
	return effect


func _make_multiplier_effect(definition: EffectDefinition, value: float) -> MultiplierEffect:
	var effect := MultiplierEffect.new()
	effect.character = definition.target
	effect.key = definition.multiplier_key

	# A good effect raises the player's stats and lowers the enemies' ones,
	# a bad effect does the opposite.
	var is_player := definition.target == StatsDirector.Characters.PLAYER
	var is_good := definition.effect_type == Effect.EffectType.GOOD
	var should_increase := is_good == is_player
	effect.multiplier = 1.0 + (value if should_increase else -value)
	return effect


func _make_spawn_effect(definition: EffectDefinition, value: float) -> SpawnEffect:
	var effect := SpawnEffect.new()
	effect.character = definition.target
	effect.field = definition.spawn_field

	var is_bad := definition.effect_type == Effect.EffectType.BAD
	var base_value = SpawnDirector.spawn_data[definition.target][definition.spawn_field]

	match definition.spawn_field:
		"enabled":
			# A bad effect brings a new enemy type in, a good one takes it out.
			effect.value = is_bad
		"count":
			var extra := int(round(lerp(1, 5, value)))
			effect.value = base_value + extra if is_bad else max(1, base_value - extra)
		"base_interval":
			# A shorter interval means more enemies.
			var factor := lerpf(0.9, 0.4, value)
			effect.value = base_value * factor if is_bad else base_value / factor
		_:
			push_error("Unknown spawn field: " + definition.spawn_field)
			effect.value = base_value
	return effect
