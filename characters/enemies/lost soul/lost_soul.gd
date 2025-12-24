class_name LostSoul
extends CharacterBody2D

@export var stats : CharacterStats

func _physics_process(delta: float) -> void:
	assert(Globals.player)

	var speed := StatsDirector.get_move_speed(
		StatsDirector.Characters.LOST_SOUL,
		stats.base_speed
	)

	var direction := position.direction_to(Globals.player.global_position)
	velocity = direction * speed

	var collision := move_and_collide(velocity * delta)
	if collision:
		var collider := collision.get_collider()
		if collider.has_method("take_damage"):
			var damage := StatsDirector.get_damage_dealt(
				StatsDirector.Characters.LOST_SOUL,
				stats.base_damage
			)
			collider.call("take_damage", damage)

func take_damage(damage: float):
	stats.current_health -= damage
	print(self, " took %d dmg. HP LEFT: %d" % [damage, stats.current_health])
	if stats.current_health < 1:
		die()

func die():
	print(self, " is dying.")
	queue_free()
