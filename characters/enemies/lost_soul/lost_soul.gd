class_name LostSoul
extends CharacterBody2D

const KNOCKBACK := 200.0

@export var stats: CharacterStats

var cooldown := 0.0


func _ready() -> void:
	stats.current_health = stats.base_health


func _physics_process(delta: float) -> void:
	assert(Globals.player)

	var speed := StatsDirector.get_move_speed(StatsDirector.Characters.LOST_SOUL, stats.base_speed)
	var direction := position.direction_to(Globals.player.global_position)
	velocity = velocity.move_toward(direction * speed, speed)

	var collision := move_and_collide(velocity * delta)
	cooldown -= delta
	if collision and cooldown < 0:
		var damage := StatsDirector.get_damage_dealt(StatsDirector.Characters.LOST_SOUL, stats.base_damage)
		collision.get_collider().call("take_damage", damage)
		cooldown = StatsDirector.get_attack_cooldown(StatsDirector.Characters.LOST_SOUL, stats.base_cooldown)


func take_damage(damage: float) -> void:
	stats.current_health -= damage
	DamageNumber.display_number(int(damage), $DamageNumberOrigin.global_position)
	$AnimationPlayer.play("hitflash")
	if stats.current_health < 1:
		die()
	else:
		# Bounce back the way it came.
		velocity *= -1
		velocity += velocity.normalized() * KNOCKBACK


func die() -> void:
	RunState.enemies_killed += 1
	queue_free()
