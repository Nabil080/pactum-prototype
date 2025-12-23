class_name Bullet
extends RigidBody2D

const SPEED := 100.0


func _launch(start_position: Vector2, target_position: Vector2):
	global_position = start_position
	var direction = (target_position - start_position).normalized()
	linear_velocity = direction * SPEED
	print("Launching bullet from ", start_position, " to ", target_position)
	print("Direction :", direction)
