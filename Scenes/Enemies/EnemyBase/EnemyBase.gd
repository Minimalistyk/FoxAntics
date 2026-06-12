class_name EnemyBase
extends CharacterBody2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
 
@export var points: int = 1
@export var move_speed: float = 50.0

const GRAVITY: float = 690.0
var player_ref: Player

func _ready() -> void:
	player_ref = get_tree().get_first_node_in_group(Constants.PLAYER_GROUP)
	if player_ref == null:
		queue_free()
	
func _physics_process(_delta: float) -> void:
	fallen_off()

func flip_me() -> void:
	animated_sprite_2d.flip_h = player_ref.global_position.x > self.global_position.x

func fallen_off() -> void:
	if position.y > 1000:
		queue_free()

func die() -> void:
	SignalHub.emit_on_create_object(position, Constants.ObjectType.EXPLOSION)
	SignalHub.emit_on_create_object(position, Constants.ObjectType.PICKUP)
	set_physics_process(false)
	queue_free()

func _on_visible_on_screen_notifier_2d_screen_entered() -> void:
	pass # Replace with function body.


func _on_hit_box_area_entered(_area: Area2D) -> void:
	die()
