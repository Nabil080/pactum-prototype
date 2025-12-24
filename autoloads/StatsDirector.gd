#class_name StatsDirector
extends Node

# Never use base stats directly.
# Always go through StatsDirector.

enum Characters { PLAYER, LOST_SOUL, HELL_HOUND, DEMON }
enum MultiplierKeys {
	DAMAGE_DEALT,
	DAMAGE_TAKEN,
	MOVE_SPEED,
	ATTACK_SPEED,
	MAX_HEALTH,
	SPAWN_RATE
}

var multipliers := {}

func _ready() -> void:
	reset()


###### BASE MULTIPLIERS

func reset():
	multipliers = {
		Characters.PLAYER: _default_player(),
		Characters.LOST_SOUL: _default_enemy(),
		Characters.HELL_HOUND: _default_enemy(),
		Characters.DEMON: _default_enemy(),
	}
	pretty_print()

func _default_player() -> Dictionary:
	return {
		MultiplierKeys.DAMAGE_DEALT: 1.0,
		MultiplierKeys.DAMAGE_TAKEN: 1.0,
		MultiplierKeys.MOVE_SPEED: 1.0,
		MultiplierKeys.ATTACK_SPEED: 1.0,
		MultiplierKeys.MAX_HEALTH: 1.0,
	}

func _default_enemy() -> Dictionary:
	return {
		MultiplierKeys.DAMAGE_DEALT: 1.0,
		MultiplierKeys.MOVE_SPEED: 1.0,
		MultiplierKeys.ATTACK_SPEED: 1.0,
		MultiplierKeys.MAX_HEALTH: 1.0,
		MultiplierKeys.SPAWN_RATE: 1.0,
	}


##### CALCUL METHODS

func get_move_speed(character: Characters, base_speed: float) -> float:
	return base_speed * multipliers[character][MultiplierKeys.MOVE_SPEED]

func get_damage_dealt(character: Characters, base_damage: float) -> float:
	return base_damage * multipliers[character][MultiplierKeys.DAMAGE_DEALT]

func get_damage_taken(target: Characters, incoming_damage: float) -> float:
	return incoming_damage * multipliers[target][MultiplierKeys.DAMAGE_TAKEN]

func get_attack_cooldown(character: Characters, base_cooldown: float) -> float:
	return base_cooldown / multipliers[character][MultiplierKeys.ATTACK_SPEED]



###### PRINT UTILS

func pretty_print():
	print("\n===== StatsDirector =====")

	var character_names := Characters.keys()
	var multiplier_names := MultiplierKeys.keys()

	for character in multipliers.keys():
		print("\n", character_names[character], ":")

		var table : Dictionary = multipliers[character]
		for key in table.keys():
			print(
				"  ",
				multiplier_names[key],
				": ",
				table[key]
			)

	print("\n=========================\n")
