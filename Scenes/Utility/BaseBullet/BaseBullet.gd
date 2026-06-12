class_name Bullet
extends Area2D

var _move_vector:= Vector2(50, -50)

func _physics_process(delta: float) -> void:
	position += _move_vector * delta
	
func setup(pos: Vector2, dir: Vector2, speed: float) -> void:
	_move_vector = dir.normalized() * speed
	global_position = pos

func _on_area_entered(_area: Area2D) -> void:
	queue_free()


func _on_body_entered(body: Node2D) -> void:
	if body is TileMapLayer:
		queue_free()
