class_name Effect
extends Resource

enum EffectType { GOOD, BAD }
enum DurationType { PERMANENT, TEMPORARY }

@export var name: String
@export var description: String
@export var effect_type: EffectType
@export var duration_type: DurationType
## Seconds, only used by temporary effects.
@export var duration := 0.0

var time_left := 0.0


func apply() -> void:
	if duration_type == DurationType.TEMPORARY:
		time_left = duration


func tick(delta: float) -> void:
	if duration_type != DurationType.TEMPORARY:
		return
	time_left -= delta
	if time_left <= 0:
		remove()


# Overridden by each kind of effect.
func remove() -> void:
	pass
