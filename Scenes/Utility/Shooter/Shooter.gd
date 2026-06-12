class_name Shooter
extends Node2D

@onready var shoot_cd_timer: Timer = $ShootCdTimer
@onready var sound: AudioStreamPlayer2D = $Sound

@export var speed: float = 50.0
@export var shoot_delay: float = 0.7
@export var bullet_key: Constants.ObjectType = Constants.ObjectType.BULLET_PLAYER

var _can_shoot: bool = true

func _ready() -> void:
	shoot_cd_timer.wait_time = shoot_delay
	
func shoot(direction: Vector2) -> void:
	if !_can_shoot:
		return	
	SignalHub.emit_on_create_bullet_setup(global_position, direction, speed, bullet_key)
	_can_shoot = false
	shoot_cd_timer.start()
	sound.play()

func _on_shoot_cd_timer_timeout() -> void:
	_can_shoot = true
