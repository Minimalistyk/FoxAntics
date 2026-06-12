extends Node2D

class_name Boss

@export var lives: int = 2
@export var points: int = 50


@onready var shooter: Shooter = $Visuals/Shooter
@onready var animation_tree: AnimationTree = $AnimationTree
@onready var hit_box: Area2D = $Visuals/HitBox
@onready var sm: AnimationNodeStateMachinePlayback = $AnimationTree["parameters/playback"]
@onready var visuals: Node2D = $Visuals

var player_ref: Player
var invincible: bool = false

func _ready() -> void:
	player_ref = get_tree().get_first_node_in_group(Constants.PLAYER_GROUP)
	if player_ref == null:
		queue_free()

func shoot() -> void:
	shooter.shoot(shooter.global_position.direction_to(player_ref.global_position))

func activate_collisions() -> void:
	hit_box.set_deferred("monitorable", true)
	hit_box.set_deferred("monitoring", true)

func die() -> void:
	SignalHub.emit_on_pickup_picked(points)
	queue_free()

func tween_hit() -> void:
	var tween: Tween = create_tween()
	tween.tween_property(visuals, "position", Vector2.ZERO, 2)
	invincible = false

func take_damage() -> void:
	if invincible:
		return
	invincible = true
	lives -= 1
	if lives<1:
		die()
		return
	sm.travel("Hit")
	tween_hit()

func _on_trigger_area_entered(_area: Area2D) -> void:
	animation_tree["parameters/conditions/on_trigger"] = true


func _on_hit_box_area_entered(_area: Area2D) -> void:
	take_damage()
