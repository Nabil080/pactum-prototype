class_name Effect
extends Resource

enum EffectType { GOOD, BAD }
enum DurationType { PERMANENT, TEMPORARY }

@export var name : String
@export var description : String

@export var effect_type : EffectType
@export var duration_type : DurationType

@export var duration := 0.0 # seconds, only used if TEMPORARY

var time_left := 0.0

func apply():
	if duration_type == DurationType.TEMPORARY:
		time_left = duration

	var type_name = EffectType.keys()[effect_type]
	var duration_name = DurationType.keys()[duration_type]

	print(
		"[EFFECT APPLY] ",
		name,
		" | ",
		type_name,
		" | ",
		duration_name,
		(
			" (" + str(duration) + "s)" if duration_type == DurationType.TEMPORARY else ""
		)
	)


func tick(delta: float):
	if duration_type != DurationType.TEMPORARY:
		return

	time_left -= delta
	if time_left <= 0:
		remove()

func remove():
	pass # implemented by subclasses


func print_self():
	var effect : Effect = self
	var type_name = Effect.EffectType.keys()[effect.effect_type]
	var duration_name = Effect.DurationType.keys()[effect.duration_type]

	print(
		"- ",
		effect.name,
		" | ",
		type_name,
		" | ",
		duration_name,
		(
			 " (" + str(int(effect.duration)) + "s)"
			if effect.duration_type == Effect.DurationType.TEMPORARY else
			 ""
		)
	)

	print("    ", effect.description)
