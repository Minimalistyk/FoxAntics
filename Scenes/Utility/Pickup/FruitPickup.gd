extends Area2D
class_name Pickup

@export var points: int = 99

@onready var AS2D: AnimatedSprite2D = $AnimatedSprite2D
@onready var sound: AudioStreamPlayer2D = $Sound

var anim_name: String

func _ready() -> void:
	var ln: Array[String] = []
	for an_name in AS2D.sprite_frames.get_animation_names():
		ln.append(an_name) 
	anim_name = ln.pick_random()
	AS2D.play(anim_name)
	points = set_points()
	start_life()

func set_points() -> int:
	if anim_name == "melon":
		return 10
	elif anim_name == "kiwi":
		return 20
	elif anim_name == "cherries":
		return 30
	elif anim_name == "bananas":
		return 40
	return 0

func start_life() -> void:
	var tween: Tween = create_tween()
	tween.tween_interval(5.0)
	for i in range(3):
		tween.tween_property(AS2D, "modulate", Color("#ffffff", 0.0), 0.5)
		tween.tween_property(AS2D, "modulate", Color("#ffffff", 1.0), 0.5)
	for i in range(8):
		tween.tween_property(AS2D, "modulate", Color("#ffffff", 0.0), 0.125)
		tween.tween_property(AS2D, "modulate", Color("#ffffff", 1.0), 0.125)
	tween.tween_callback(queue_free)

func _on_area_entered(_area: Area2D) -> void:
	SignalHub.emit_on_pickup_picked(points)
	hide()
	sound.play()
	set_deferred("monitoring", false)

func _on_life_timer_timeout() -> void:
	queue_free()

func _on_sound_finished() -> void:
	queue_free()
