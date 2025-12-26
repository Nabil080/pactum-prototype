class_name LostSoul
extends CharacterBody2D

@export var stats : CharacterStats
var cooldown := 0.0

func _physics_process(delta: float) -> void:
	assert(Globals.player)

	var speed := StatsDirector.get_move_speed(
		StatsDirector.Characters.LOST_SOUL,
		stats.base_speed
	)

	var direction := position.direction_to(Globals.player.global_position)
	velocity = velocity.move_toward(direction * speed, speed)

	var collision := move_and_collide(velocity * delta)
	cooldown -= delta
	if collision and cooldown < 0:
		var collider := collision.get_collider()
		var damage := StatsDirector.get_damage_dealt(
			StatsDirector.Characters.LOST_SOUL,
			stats.base_damage
		)
		collider.call("take_damage", damage)
		cooldown = StatsDirector.get_attack_cooldown(StatsDirector.Characters.LOST_SOUL, stats.base_cooldown)

const KNOCKBACK := 200.0
func take_damage(damage: float):
	stats.current_health -= damage
	DamageNumber.display_number(int(damage), $DamageNumberOrigin.global_position)
	$AnimationPlayer.play("hitflash")
	if stats.current_health < 1:
		die()
	else:
		velocity *= -1 # Reverse the velocity
		velocity += velocity.normalized() * KNOCKBACK # Add the knockback value

func die():
	RunState.enemy_killed += 1
	queue_free()
