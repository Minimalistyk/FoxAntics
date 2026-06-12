extends AnimatedSprite2D
class_name Explosion

@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D

func _ready() -> void:
	audio_stream_player_2d.play()

func _on_animation_finished() -> void:
	queue_free()
