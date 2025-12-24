#class_name RunState
extends Node

var time_survived := 0.0
var pacts_taken : Array = []
var is_active := false

func start_run():
	time_survived = 0.0
	pacts_taken.clear()
	is_active = true

func end_run():
	is_active = false
