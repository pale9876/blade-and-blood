extends Node2D


@onready var from: Area2D = $From
@onready var to: Area2D = $To


func _physics_process(_delta: float) -> void:
	var _dict: Dictionary = Cast.cast_shape(
		(from.get_node(^"CollisionShape2D") as CollisionShape2D),
		to.global_position,
		1,
		[from.get_rid()],
		true,
		func (_result: Dictionary) -> void:
			print(_result)
	)
	
	var _ray: Dictionary = Cast.cast_ray(
		from, to.global_position, 1, [from.get_rid()]
	)

	print(_ray)





	
