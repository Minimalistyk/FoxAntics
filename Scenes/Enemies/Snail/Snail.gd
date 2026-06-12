class_name Snail
extends EnemyBase
@onready var floor_ray_cast: RayCast2D = $FloorRayCast

func _physics_process(delta: float) -> void:
	super._physics_process(delta)
	velocity.y += delta * GRAVITY
	velocity.x = move_speed if animated_sprite_2d.flip_h == true else -move_speed
	move_and_slide()
	flipping()
	
func flipping() -> void:
	if !floor_ray_cast.is_colliding() or is_on_wall():
		animated_sprite_2d.flip_h = !animated_sprite_2d.flip_h
		floor_ray_cast.position.x = -floor_ray_cast.position.x
