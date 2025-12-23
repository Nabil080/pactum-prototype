extends CharacterBody2D


const SPEED = 25.0


func _physics_process(_delta: float) -> void:
	var direction := position.direction_to(Globals.player.position)
	velocity = direction * SPEED
	move_and_slide()
