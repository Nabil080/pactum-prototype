class_name Player
extends CharacterBody2D

const BULLET_SCENE := preload("res://characters/player/bullet.tscn")

const SPEED = 50.0

func _ready() -> void:
	Globals.player = self

func _physics_process(_delta: float) -> void:
	# Movements
	var direction := Input.get_vector("left", "right", "up", "down")
	velocity = direction * SPEED
	move_and_slide()
	
	# Shooting
	if Input.is_action_pressed("shoot"):
		_shoot()

func _shoot():
	var target := get_global_mouse_position()
	var bullet := BULLET_SCENE.instantiate() as Bullet
	bullet._launch(position, target)
	get_tree().current_scene.add_child.call_deferred(bullet)
