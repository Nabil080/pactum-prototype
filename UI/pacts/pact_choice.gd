class_name PactChoice
extends CanvasLayer

# The run is paused while this screen is open, until a card is clicked.

func _ready() -> void:
	_show_pact($Panel/PactCard, EffectFactory.roll_pact())
	_show_pact($Panel/PactCard2, EffectFactory.roll_pact())


func _show_pact(card: PactCard, pact: Pact) -> void:
	card.pact = pact
	card.update_pact()


func _on_pact_card_clicked(pact: Pact) -> void:
	RunState.add_pact(pact)
	RunState.resume_run()
	queue_free()
