extends VBoxContainer

@onready var lives_label: Label = $Lives/Value
@onready var kills_label: Label = $Kills/Value
@onready var time_label: Label = $Time/Value
@onready var health_bar: ProgressBar = $HealthBar

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	RunState._lives_changed.connect(_update_label.bind(lives_label))
	RunState._kills_changed.connect(_update_label.bind(kills_label))
	RunState._time_changed.connect(_update_label.bind(time_label))
	
	Globals.player.health_changed.connect(_update_healthbar)
	
func _update_label(value: int, label: Label):
	label.text = str(value)

func _update_healthbar(health: float):
	health_bar.max_value = Globals.player.stats.base_health
	health_bar.value = health
