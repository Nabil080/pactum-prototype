class_name PactCard
extends Panel

@export var pact : Pact

signal clicked(pact: Pact)

func update_pact():
	$VBoxContainer/MarginContainer/EffectsContainer/EffectOne.text = pact.good.description
	$VBoxContainer/MarginContainer/EffectsContainer/EffectTwo.text = pact.bad.description

func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton \
	and event.button_index == MOUSE_BUTTON_LEFT \
	and event.pressed:
		clicked.emit(pact)
