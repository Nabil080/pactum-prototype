class_name CharacterStats
extends Resource

@export_group("Movement")
@export var base_speed := 50.0
@export_group("Health")
@export var base_health := 100.0
@export_group("Damage")
@export var base_damage := 10.0
@export var base_cooldown := 0.3

var current_health := base_health
