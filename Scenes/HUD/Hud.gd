extends Control

@onready var score_label: Label = $MContainer/ScoreLabel

var score: int = 0

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		GameManager.load_main()

func _ready() -> void:
	add_score(GameManager.cached_score)

func _enter_tree() -> void:
	SignalHub.on_pickup_picked.connect(add_score)

func _exit_tree() -> void:
	GameManager.try_add_new_score(score)

func add_score(points: int) -> void:
	score += points
	score_label.text = "%04d" % score
