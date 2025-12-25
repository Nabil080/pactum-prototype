class_name Pact
extends Resource

@export var good : Effect
@export var bad : Effect


func print_self():
	print("===========PACT===========")
	good.print_self()
	bad.print_self()
	print("==========================")
