class_name PactChoice
extends CanvasLayer

var pacts := {"left": Pact, "right": Pact}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	roll_pacts()
	show_pacts()


func roll_pacts():
	pacts.left = EffectFactory.roll_pact() as Pact
	pacts.right = EffectFactory.roll_pact() as Pact
	pacts.left.print_self()
	pacts.right.print_self()

func show_pacts():
	$Panel/PactCard.pact = pacts.left
	$Panel/PactCard.update_pact()
	$Panel/PactCard2.pact = pacts.right
	$Panel/PactCard2.update_pact()


func _on_pact_card_clicked(pact: Pact) -> void:
	RunState.add_pact(pact)
	RunState.resume_run()
	queue_free()
