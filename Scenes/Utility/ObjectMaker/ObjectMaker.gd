extends Node2D

const OBJECT_SCENES: Dictionary[Constants.ObjectType, PackedScene] = {
	Constants.ObjectType.BULLET_PLAYER: preload("uid://bhh37rwfur5kr"),
	Constants.ObjectType.BULLET_ENEMY: preload("uid://d2bc4qikgjo8b"),
	Constants.ObjectType.EXPLOSION: preload("uid://basq12wand3kl"),
	Constants.ObjectType.PICKUP: preload("uid://c0wixd50kwlnf")
}

func _enter_tree() -> void:
	SignalHub.on_create_bullet_setup.connect(on_create_bullet_setup)
	SignalHub.on_create_object.connect(on_create_object)
	

func on_create_bullet_setup(pos: Vector2, dir: Vector2, speed: float, ob_type: Constants.ObjectType) -> void:
	if !OBJECT_SCENES.has(ob_type):
		print("Error ObjectMaker.GD, on_create_bullet_setup")
		return
	var nb: Bullet = OBJECT_SCENES[ob_type].instantiate()
	nb.setup(pos, dir, speed)
	call_deferred("add_child", nb)
	
func on_create_object(pos: Vector2, ob_type: Constants.ObjectType) -> void:
	if !OBJECT_SCENES.has(ob_type):
		print("Error ObjectMaker.GD, on_create_object")
		return
	var ne = OBJECT_SCENES[ob_type].instantiate() #didnt assin aby type cuz explosion and pickup use it
	ne.global_position = pos
	call_deferred("add_child", ne)
