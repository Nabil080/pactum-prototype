class_name PactCard
extends Panel

signal clicked(pact: Pact)

@export var pact: Pact


func update_pact() -> void:
	$VBoxContainer/MarginContainer/EffectsContainer/EffectOne.text = pact.good.description
	$VBoxContainer/MarginContainer/EffectsContainer/EffectTwo.text = pact.bad.description


func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton \
	and event.button_index == MOUSE_BUTTON_LEFT \
	and event.pressed:
		clicked.emit(pact)
