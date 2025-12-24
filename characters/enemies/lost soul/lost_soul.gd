class_name LostSoul
extends CharacterBody2D


@export var stats : CharacterStats


func _physics_process(delta: float) -> void:
	assert(Globals.player)
	var direction := position.direction_to(Globals.player.global_position)
	velocity = direction * stats.base_speed
	
	var collision := move_and_collide(velocity * delta)
	if collision:
		var collider := collision.get_collider()
		assert(collider.has_method("take_damage"))
		collider.call("take_damage", stats.damage)

func take_damage(damage: float):
	stats.current_health -= damage
	print(self, " took %d dmg. HP LEFT: %d"%[damage, stats.current_health])
	if stats.current_health < 1:
		die()

func die():
	print(self, " is dying.")
	queue_free()
