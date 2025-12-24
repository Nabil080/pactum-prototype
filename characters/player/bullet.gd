class_name Bullet
extends RigidBody2D

const SPEED := 100.0

var owner_character : StatsDirector.Characters
var base_damage : float

func _launch(start_position: Vector2, target_position: Vector2):
	var direction := start_position.direction_to(target_position)
	global_position = start_position
	apply_central_impulse(direction * SPEED)

func _on_body_entered(body: Node) -> void:
	if not body.has_method("take_damage"):
		return

	var damage := StatsDirector.get_damage_dealt(
		owner_character,
		base_damage
	)

	body.call("take_damage", damage)
	queue_free()
