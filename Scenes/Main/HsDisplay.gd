extends VBoxContainer

class_name HighScoreDisplayer

@onready var label_score: Label = $LabelScore
@onready var label_time: Label = $LabelTime


var high_score: HighScore = null

func _ready() -> void:
	if !high_score:
		queue_free()
	else:
		label_score.text = "%04d" % high_score.score
		label_time.text = high_score.date_scored
		run_tween()
	
	
func run_tween() -> void:
	var tween: Tween = create_tween()
	tween.tween_property(self, "modulate", Color("#ffffff", 1.0), 0.8)

func setup(_high_score: HighScore) -> void:
	high_score = _high_score
