class_name Player
extends CharacterBody2D

const DAMAGE = preload("uid://dttebpqplwi74")
const JUMP = preload("uid://nk4p2qe20kck")

@onready var sprite: Sprite2D = %Sprite2D
@onready var debug_label_1: Label = %DebugLabel1
@onready var animation_tree: AnimationTree = $AnimationTree
@onready var shooter: Shooter = $Shooter
@onready var sound: AudioStreamPlayer2D = $Sound
@onready var hurt_timer: Timer = $HurtTimer

var is_hurt: bool = false
var invincible: bool = false


const GRAVITY: float = 690.0
const MOVE_SPEED: float = 150.0
const JUMP_ADD_FORCE: float = 20.0
const JUMP_MAX_FORCE: float = 210.0
const JUMP_MIN_FORCE: float = 50.0
const FALL_MAX_SPEED: float = 500
const QUICKFALL_MAX_SPEED: float = 800
const ALLOW_JUMP_FRAMES: int = 4
const HURT_JUMP_VELOCITY: Vector2 = Vector2(0, -130)

var frames_since_buffor: int = 99
var frames_since_ground: int = 99
var frames_since_jump: int = 99

var apply_gravity: bool = true

func _ready() -> void:
	animation_tree.active = true # edytor pokazywal mi psotac w fazie skoku wiec wylaczam w edytorze a w kodzie wlaczam animacje od razu XD

func _enter_tree() -> void:
	add_to_group(Constants.PLAYER_GROUP)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("shoot"):
		var dir: Vector2 = Vector2.LEFT if sprite.flip_h else Vector2.RIGHT
		shooter.shoot(dir)

func _physics_process(delta: float) -> void:
	get_input(delta)
	
	fallen_off()
	move_and_slide()
	update_debug_label()

func play_effect(effect: AudioStream) -> void:
	sound.stop()
	sound.stream = effect
	sound.play()

func get_input(delta) -> void:
	player_jump_and_gravity(delta)
	if is_hurt: 
		return
	player_movement(delta)

func player_movement(_delta: float) -> void:
	velocity.x = MOVE_SPEED * Input.get_axis("left", "right")
	if !is_zero_approx(velocity.x):
		sprite.flip_h = velocity.x < 0 

func player_jump_and_gravity(delta: float) -> void:
	if not is_on_floor(): #adding frames from ground/jump/buffor, just prefer this over a timer 
		if Input.is_action_just_pressed("jump"):
			frames_since_buffor = 0
		frames_since_buffor+=1
		frames_since_ground+=1
		if frames_since_ground > 3:
			set_collision_mask_value(2, true)
		frames_since_jump += 1 #gravity free time, also here I prefare using frames over timer, if failing apply_gravity was never false so its fine
		if frames_since_jump > 3:
			apply_gravity = true
	else: 
		frames_since_ground = 0
		
	if (Input.is_action_just_pressed("jump") or frames_since_buffor < 6) and (is_on_floor() or frames_since_ground < ALLOW_JUMP_FRAMES) and Input.is_action_pressed("down"):
		if Input.is_action_pressed("left"): #TO JEST DO NAPRAWY
			velocity.x = 1 # po prostu bez tego kolizje sie bolkuja o sciany przy spadaniu i "chodzeniu w sciane"
		elif Input.is_action_pressed("right"): #wiec sztuczenie w jednej klatce odchodze od sciany
			velocity.x = -1
		set_collision_mask_value(2, false)
	elif (Input.is_action_just_pressed("jump") or frames_since_buffor < 6) and (is_on_floor() or frames_since_ground < ALLOW_JUMP_FRAMES):
		velocity.y = -JUMP_MAX_FORCE
		apply_gravity = false
		frames_since_jump = 0
		frames_since_ground = 99
		frames_since_buffor = 99
		play_effect(JUMP)
	if Input.is_action_just_released("jump") and velocity.y<0:
		apply_gravity = true
		velocity.y *= 0.5
		
	if Input.is_action_pressed("down") and not is_on_floor(): #intentional fast falling
		sprite.scale = Vector2(0.80, 1.2)
		velocity.y += GRAVITY * delta * 1.5
		velocity.y = clampf(velocity.y, -JUMP_MAX_FORCE, QUICKFALL_MAX_SPEED)
	elif velocity.y > 0: #fast falling 
		sprite.scale = Vector2(1, 1)
		velocity.y += GRAVITY * delta * 1.3
		velocity.y = clampf(velocity.y, -JUMP_MAX_FORCE, FALL_MAX_SPEED)
	elif apply_gravity: #normal gravity on ground
		sprite.scale = Vector2(1, 1)
		velocity.y += GRAVITY * delta

func fallen_off() -> void:
	if position.y > 1000:
		queue_free()

func update_debug_label() -> void:
	var ds: String = ""
	ds += "Floor: %s\n" % [is_on_floor()]
	ds += "Pos: %.1f, %.1f\n" % [position.x, position.y]
	ds += "Vel: %.1f, %.1f\n" % [velocity.x, velocity.y]
	debug_label_1.text = ds

func applay_hit_jump()->void:
	is_hurt = true
	velocity = HURT_JUMP_VELOCITY
	play_effect(DAMAGE)
	hurt_timer.start()
		
func applay_hit()->void:
	if invincible or is_hurt:
		return
	go_invincible()
	applay_hit_jump()

func _on_hit_box_area_entered(_area: Area2D) -> void:
	call_deferred("applay_hit")

func go_invincible() -> void:
	if invincible:
		return
	invincible = true
	
	var tween: Tween = create_tween()
	for i in range(3):
		tween.tween_property(sprite, "modulate", Color("#ffffff", 0.0), 0.5)
		tween.tween_property(sprite, "modulate", Color("#ffffff", 1.0), 0.5)
	tween.tween_property(self, "invincible", false, 0)

func _on_hurt_timer_timeout() -> void:
	is_hurt = false
