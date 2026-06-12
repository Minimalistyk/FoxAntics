extends EnemyBase

@export var fly_speed: Vector2 = Vector2(35, 15)

@onready var player_detecotr: RayCast2D = $PlayerDetecotr
@onready var direction_timer: Timer = $DirectionTimer
@onready var shooter: Shooter = $Shooter

var _seen_player: bool = false

func _physics_process(delta: float) -> void:
	super._physics_process(delta)
	if !_seen_player:
		return
	velocity = fly_speed
	move_and_slide()
	shoot()

func shoot() -> void:
	if player_detecotr.is_colliding():
		var dir: Vector2 = global_position.direction_to(player_ref.global_position)
		shooter.shoot(dir)

func fly_to_player() -> void:
	fly_speed.x = 15 if player_ref.global_position.x > self.global_position.x else -15

func _on_visible_on_screen_notifier_2d_screen_entered() -> void:
	if !_seen_player:
		_seen_player = true
		fly_to_player()
		animated_sprite_2d.play("fly")
		direction_timer.start()

func _on_direction_timer_timeout() -> void:
	fly_to_player()
	flip_me()
