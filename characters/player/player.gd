class_name Player
extends CharacterBody2D

signal health_changed(health: float)

const BULLET_SCENE := preload("res://characters/player/bullet.tscn")

@export var stats: CharacterStats

var cooldown := 0.0


func _ready() -> void:
	Globals.player = self
	stats.current_health = stats.base_health


func _physics_process(delta: float) -> void:
	var direction := Input.get_vector("left", "right", "up", "down")
	var speed := StatsDirector.get_move_speed(StatsDirector.Characters.PLAYER, stats.base_speed)
	velocity = direction * speed
	move_and_slide()

	cooldown -= delta
	if Input.is_action_pressed("shoot") and cooldown < 0:
		_shoot()


func _shoot() -> void:
	var bullet := BULLET_SCENE.instantiate() as Bullet
	bullet.owner_character = StatsDirector.Characters.PLAYER
	bullet.base_damage = stats.base_damage
	bullet.launch(position, get_global_mouse_position())
	get_tree().current_scene.add_child.call_deferred(bullet)
	cooldown = StatsDirector.get_attack_cooldown(StatsDirector.Characters.PLAYER, stats.base_cooldown)


func take_damage(damage: float) -> void:
	var final_damage := StatsDirector.get_damage_taken(StatsDirector.Characters.PLAYER, damage)
	stats.current_health -= final_damage
	health_changed.emit(stats.current_health)
	DamageNumber.display_number(int(final_damage), $DamageNumberOrigin.global_position, Color.YELLOW)
	if stats.current_health < 1:
		die()


func die() -> void:
	RunState.lives_left -= 1
	if RunState.lives_left <= 0:
		Globals.restart()
		return
	stats.current_health = stats.base_health
	health_changed.emit(stats.current_health)
