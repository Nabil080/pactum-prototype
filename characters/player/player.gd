class_name Player
extends CharacterBody2D

const BULLET_SCENE := preload("res://characters/player/bullet.tscn")

@export var stats : CharacterStats

func _ready() -> void:
	Globals.player = self

func _physics_process(_delta: float) -> void:
	# Movements
	var direction := Input.get_vector("left", "right", "up", "down")
	velocity = direction * stats.current_speed
	move_and_slide()
	
	# Shooting
	if Input.is_action_just_pressed("shoot"):
		_shoot()

func _shoot():
	var target := get_global_mouse_position()
	var bullet := BULLET_SCENE.instantiate() as Bullet
	bullet._launch(position, target)
	get_tree().current_scene.add_child.call_deferred(bullet)

func take_damage(damage: float):
	stats.current_health -= damage
	print(self, " took %d dmg. HP LEFT: %d"%[damage, stats.current_health])
	if stats.current_health < 1:
		die()

func die():
	print(self, " is dying.")
	#queue_free()
