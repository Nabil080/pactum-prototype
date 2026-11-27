class_name Bullet
extends RigidBody2D

## Units per second.
@export var speed := 150.0
## Max travel distance in world units.
@export var max_range := 100.0

var owner_character: StatsDirector.Characters
var base_damage: float

var _start_position: Vector2


func _ready() -> void:
	lock_rotation = true


func launch(start_position: Vector2, target_position: Vector2) -> void:
	_start_position = start_position
	global_position = start_position
	linear_velocity = start_position.direction_to(target_position) * speed


func _physics_process(_delta: float) -> void:
	if global_position.distance_to(_start_position) >= max_range:
		queue_free()


func _on_body_entered(body: Node) -> void:
	if not body.has_method("take_damage"):
		return
	body.call("take_damage", StatsDirector.get_damage_dealt(owner_character, base_damage))
	queue_free()
