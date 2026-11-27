extends Camera2D

@export var min_zoom := 0.25
@export var max_zoom := 1.0
## How much the zoom changes per mouse wheel step.
@export var zoom_step := 0.1
@export var zoom_speed := 10.0

var target_zoom := Vector2.ONE


func _ready() -> void:
	target_zoom = zoom


func _process(delta: float) -> void:
	zoom = zoom.lerp(target_zoom, zoom_speed * delta)


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("zoom_in"):
		_zoom(zoom_step)
	elif event.is_action_pressed("zoom_out"):
		_zoom(-zoom_step)


func _zoom(amount: float) -> void:
	target_zoom += Vector2(amount, amount)
	target_zoom = target_zoom.clamp(Vector2(min_zoom, min_zoom), Vector2(max_zoom, max_zoom))
