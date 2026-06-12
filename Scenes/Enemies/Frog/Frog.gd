extends EnemyBase
class_name  Frog

@onready var jump_timer: Timer = $JumpTimer

const JUMP_VELOCITY: Vector2 = Vector2(100, -150)

var _seen_player: bool = false
var _can_jump: bool = false

func _physics_process(delta: float) -> void:
	super._physics_process(delta)
	velocity.y += delta * GRAVITY
	if is_on_floor():
		flip_me()
		velocity.x = 0
		animated_sprite_2d.play("idle")
	jump()
	move_and_slide()

func jump() -> void:
	if !_can_jump or !is_on_floor() or !_seen_player:
		return
	velocity = JUMP_VELOCITY if animated_sprite_2d.flip_h else Vector2(-JUMP_VELOCITY.x, JUMP_VELOCITY.y)
	_can_jump = false
	start_timer()
	animated_sprite_2d.play("jump")
	

func start_timer() -> void:
	var sec = randf_range(1,5)
	jump_timer.start(sec)

func _on_jump_timer_timeout() -> void:
	_can_jump = true

func _on_visible_on_screen_notifier_2d_screen_entered() -> void:
	if !_seen_player:
		_seen_player = true
		start_timer()
