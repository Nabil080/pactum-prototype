class_name Player
extends CharacterBody2D

const BULLET_SCENE := preload("res://characters/player/bullet.tscn")

@export var stats : CharacterStats

var cooldown := 0.0

signal health_changed(health: float)

func _ready() -> void:
	Globals.player = self

func _physics_process(delta: float) -> void:
	# Movement
	var direction := Input.get_vector("left", "right", "up", "down")
	var speed := StatsDirector.get_move_speed(
		StatsDirector.Characters.PLAYER,
		stats.base_speed
	)
	velocity = direction * speed
	move_and_slide()

	# Shooting
	cooldown -= delta
	if Input.is_action_pressed("shoot") and cooldown < 0:
		_shoot()

func _shoot():
	var target := get_global_mouse_position()
	var bullet := BULLET_SCENE.instantiate() as Bullet
	bullet.owner_character = StatsDirector.Characters.PLAYER
	bullet.base_damage = stats.base_damage
	bullet._launch(position, target)
	get_tree().current_scene.add_child.call_deferred(bullet)
	cooldown = StatsDirector.get_attack_cooldown(StatsDirector.Characters.PLAYER, stats.base_cooldown)

func take_damage(damage: float):
	var final_damage := StatsDirector.get_damage_taken(
		StatsDirector.Characters.PLAYER,
		damage
	)
	stats.current_health -= final_damage
	health_changed.emit(stats.current_health)
	DamageNumber.display_number(int(final_damage), $DamageNumberOrigin.global_position, Color.YELLOW)
	if stats.current_health < 1:
		die()

func die():
	RunState.lives_left -= 1
