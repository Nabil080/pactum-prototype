class_name Bullet
extends RigidBody2D

const SPEED := 100.0


func _launch(start_position: Vector2, target_position: Vector2):
	print("Launching bullet from ", start_position, " to ", target_position)
	var direction := start_position.direction_to(target_position)
	apply_central_impulse(direction * SPEED)
	global_position = start_position
	get_colliding_bodies()


func _on_body_entered(body: Node) -> void:
	print("Bullet collided")
	assert(body.has_method("take_damage"))
	body.call("take_damage", Globals.player.stats.damage)
	queue_free()
