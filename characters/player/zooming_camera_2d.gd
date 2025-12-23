extends Camera2D

@export var min_zoom := 0.25            # Closest zoom-in
@export var max_zoom := 1.0            # Farthest zoom-out
@export var zoom_step := 0.1          # How much zoom changes per input
@export var zoom_speed := 10.0          # How fast zoom interpolates

var target_zoom := Vector2.ONE

func _ready():
	target_zoom = zoom

func _process(delta):
	# Smoothly interpolate toward target zoom
	zoom = zoom.lerp(target_zoom, zoom_speed * delta)

func _input(event):
	if event.is_action_pressed("zoom_in"):
		_zoom(zoom_step)
	elif event.is_action_pressed("zoom_out"):
		_zoom(-zoom_step)

func _zoom(amount: float):
	target_zoom += Vector2(amount, amount)
	target_zoom = target_zoom.clamp(
		Vector2(min_zoom, min_zoom),
		Vector2(max_zoom, max_zoom),
	)
