#class_name EffectDefinitions
extends Node

var definitions : Array[EffectDefinition] = []

func _ready() -> void:
	_register_definitions()

func _add(def: EffectDefinition) -> void:
	definitions.append(def)

func _register_definitions():
	# =========================
	# PLAYER – GOOD
	# =========================

	var dmg_up := EffectDefinition.new()
	dmg_up.name = "Battle Fervor"
	dmg_up.description_template = "+{value}% damage"
	dmg_up.effect_type = Effect.EffectType.GOOD
	#dmg_up.duration_type = Effect.DurationType.TEMPORARY
	dmg_up.is_multiplier = true
	dmg_up.target = StatsDirector.Characters.PLAYER
	dmg_up.multiplier_key = StatsDirector.MultiplierKeys.DAMAGE_DEALT
	_add(dmg_up)

	var speed_up := EffectDefinition.new()
	speed_up.name = "Swift Escape"
	speed_up.description_template = "+{value}% movement speed"
	speed_up.effect_type = Effect.EffectType.GOOD
	#speed_up.duration_type = Effect.DurationType.TEMPORARY
	speed_up.is_multiplier = true
	speed_up.target = StatsDirector.Characters.PLAYER
	speed_up.multiplier_key = StatsDirector.MultiplierKeys.MOVE_SPEED
	_add(speed_up)

	# =========================
	# PLAYER – BAD
	# =========================

	var frailty := EffectDefinition.new()
	frailty.name = "Frailty"
	frailty.description_template = "+{value}% damage taken"
	frailty.effect_type = Effect.EffectType.BAD
	#frailty.duration_type = Effect.DurationType.PERMANENT
	frailty.is_multiplier = true
	frailty.target = StatsDirector.Characters.PLAYER
	frailty.multiplier_key = StatsDirector.MultiplierKeys.DAMAGE_TAKEN
	_add(frailty)

	var sluggish := EffectDefinition.new()
	sluggish.name = "Heavy Limbs"
	sluggish.description_template = "-{value}% movement speed"
	sluggish.effect_type = Effect.EffectType.BAD
	#sluggish.duration_type = Effect.DurationType.TEMPORARY
	sluggish.is_multiplier = true
	sluggish.target = StatsDirector.Characters.PLAYER
	sluggish.multiplier_key = StatsDirector.MultiplierKeys.MOVE_SPEED
	_add(sluggish)


	# =========================
	# ENEMY – BAD (PLAYER BENEFIT)
	# =========================

	var weak_souls := EffectDefinition.new()
	weak_souls.name = "Withering Souls"
	weak_souls.description_template = "-{value}% enemy damage"
	weak_souls.effect_type = Effect.EffectType.GOOD
	#weak_souls.duration_type = Effect.DurationType.TEMPORARY
	weak_souls.is_multiplier = true
	weak_souls.target = StatsDirector.Characters.LOST_SOUL
	weak_souls.multiplier_key = StatsDirector.MultiplierKeys.DAMAGE_DEALT
	weak_souls.requires_enemy_enabled = true
	_add(weak_souls)


	# =========================
	# ENEMY – GOOD (PLAYER PUNISHMENT)
	# =========================

	var infernal_growth := EffectDefinition.new()
	infernal_growth.name = "Infernal Growth"
	infernal_growth.description_template = "+{value}% enemy health"
	infernal_growth.effect_type = Effect.EffectType.BAD
	#infernal_growth.duration_type = Effect.DurationType.PERMANENT
	infernal_growth.is_multiplier = true
	infernal_growth.target = StatsDirector.Characters.LOST_SOUL
	infernal_growth.multiplier_key = StatsDirector.MultiplierKeys.MAX_HEALTH
	infernal_growth.requires_enemy_enabled = true
	_add(infernal_growth)


	# =========================
	# SPAWN EFFECTS
	# =========================

	var swarm := EffectDefinition.new()
	swarm.name = "Encroaching Swarm"
	swarm.description_template = "Enemies spawn faster"
	swarm.effect_type = Effect.EffectType.BAD
	#swarm.duration_type = Effect.DurationType.TEMPORARY
	swarm.is_multiplier = false
	swarm.target = StatsDirector.Characters.LOST_SOUL
	swarm.spawn_field = "enabled" # or SPAWN_RATE via multiplier
	_add(swarm)
