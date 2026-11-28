extends CanvasLayer

@onready var lives_label: Label = $Root/TopLeft/Lives/Value
@onready var kills_label: Label = $Root/TopLeft/Kills/Value
@onready var time_label: Label = $Root/TopLeft/Time/Value
@onready var pact_label: Label = $Root/TopRight/Pact/Value
@onready var health_bar: ProgressBar = $Root/TopLeft/HealthBar


func _ready() -> void:
	RunState.lives_changed.connect(_update_label.bind(lives_label))
	RunState.kills_changed.connect(_update_label.bind(kills_label))
	RunState.time_changed.connect(_update_label.bind(time_label))
	RunState.pact_time_changed.connect(_update_label.bind(pact_label))
	Globals.player.health_changed.connect(_update_health_bar)


func _update_label(value: int, label: Label) -> void:
	label.text = str(value)


func _update_health_bar(health: float) -> void:
	health_bar.max_value = Globals.player.stats.base_health
	health_bar.value = health
