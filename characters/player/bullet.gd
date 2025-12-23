class_name Bullet
extends RigidBody2D

const SPEED := 100.0


func _launch(start_position: Vector2, target_position: Vector2):
	print("Launching bullet from ", start_position, " to ", target_position)
	var direction := start_position.direction_to(target_position)
	apply_central_impulse(direction * SPEED)
	global_position = start_position
