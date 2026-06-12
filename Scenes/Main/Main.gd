extends Control

@onready var grid_container: GridContainer = $MarginContainer/GridContainer
const HS_DISPLAY = preload("uid://cbxef58a8uckf")

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		GameManager.load_next_level()

func _ready() -> void:
	set_scores()
	GameManager.cached_score = 0

func set_scores() -> void:
	for score: HighScore in GameManager.high_scores.get_scores_list():
		var hsd: HighScoreDisplayer = HS_DISPLAY.instantiate()
		hsd.setup(score)
		grid_container.add_child(hsd)
