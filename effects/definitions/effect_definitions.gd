extends Node

# Every effect a pact can roll. A pact takes one GOOD and one BAD effect.

var definitions: Array[EffectDefinition] = []


func _ready() -> void:
	_register_definitions()


func _register_definitions() -> void:
	# Player, good
	_add_multiplier("Battle Fervor", "+{value}% damage", Effect.EffectType.GOOD,
		StatsDirector.Characters.PLAYER, StatsDirector.MultiplierKeys.DAMAGE_DEALT)
	_add_multiplier("Swift Escape", "+{value}% movement speed", Effect.EffectType.GOOD,
		StatsDirector.Characters.PLAYER, StatsDirector.MultiplierKeys.MOVE_SPEED)

	# Player, bad
	_add_multiplier("Frailty", "+{value}% damage taken", Effect.EffectType.BAD,
		StatsDirector.Characters.PLAYER, StatsDirector.MultiplierKeys.DAMAGE_TAKEN)
	_add_multiplier("Heavy Limbs", "-{value}% movement speed", Effect.EffectType.BAD,
		StatsDirector.Characters.PLAYER, StatsDirector.MultiplierKeys.MOVE_SPEED)

	# Enemies, good for the player
	_add_multiplier("Withering Souls", "-{value}% enemy damage", Effect.EffectType.GOOD,
		StatsDirector.Characters.LOST_SOUL, StatsDirector.MultiplierKeys.DAMAGE_DEALT, true)

	# Enemies, bad for the player
	_add_multiplier("Infernal Growth", "+{value}% enemy health", Effect.EffectType.BAD,
		StatsDirector.Characters.LOST_SOUL, StatsDirector.MultiplierKeys.MAX_HEALTH, true)

	# Spawns
	var swarm := EffectDefinition.new()
	swarm.name = "Encroaching Swarm"
	swarm.description_template = "Enemies spawn faster"
	swarm.effect_type = Effect.EffectType.BAD
	swarm.is_multiplier = false
	swarm.target = StatsDirector.Characters.LOST_SOUL
	swarm.spawn_field = "enabled"
	definitions.append(swarm)


func _add_multiplier(
	effect_name: String,
	description: String,
	type: Effect.EffectType,
	target: StatsDirector.Characters,
	key: StatsDirector.MultiplierKeys,
	requires_enemy := false
) -> void:
	var definition := EffectDefinition.new()
	definition.name = effect_name
	definition.description_template = description
	definition.effect_type = type
	definition.is_multiplier = true
	definition.target = target
	definition.multiplier_key = key
	definition.requires_enemy_enabled = requires_enemy
	definitions.append(definition)
