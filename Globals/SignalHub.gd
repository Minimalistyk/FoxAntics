extends Node

signal on_create_bullet_setup(
	pos: Vector2,
	dir: Vector2,
	speed: float,
	ob_type: Constants.ObjectType
	)

signal on_create_object(pos, ob_type)

signal on_pickup_picked(points: int)

func emit_on_create_bullet_setup(pos: Vector2, dir: Vector2, speed: float, ob_type: Constants.ObjectType) -> void:
		on_create_bullet_setup.emit(pos, dir, speed, ob_type)

func emit_on_create_object(pos: Vector2, ob_type: Constants.ObjectType) -> void:
	on_create_object.emit(pos, ob_type)

func emit_on_pickup_picked(points: int) -> void:
	on_pickup_picked.emit(points)
