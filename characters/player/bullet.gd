class_name Bullet
extends RigidBody2D

@export var speed := 150.0        # Units per second
@export var _range := 100.0        # Max travel distance (world units)

var owner_character : StatsDirector.Characters
var base_damage : float

var _start_position : Vector2


func _ready() -> void:
	# Bullets should not rotate due to physics
	lock_rotation = true


func _launch(start_position: Vector2, target_position: Vector2) -> void:
	_start_position = start_position
	global_position = start_position

	var direction := start_position.direction_to(target_position)
	linear_velocity = direction * speed


func _physics_process(_delta: float) -> void:
	if global_position.distance_to(_start_position) >= _range:
		queue_free()


func _on_body_entered(body: Node) -> void:
	if not body.has_method("take_damage"):
		return

	var damage := StatsDirector.get_damage_dealt(
		owner_character,
		base_damage
	)

	body.call("take_damage", damage)
	queue_free()
