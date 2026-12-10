@icon("uid://8y8joebhbq4p")
@tool
extends StaticBody2D
class_name FieldObstacle


@export_range(1, 9, 1) var durability_count: int = 5:
	set(_val):
		durability_count = _val
		if !Engine.is_editor_hint():
			if durability_count == 0:
				queue_free.call_deferred()


func _init() -> void:
	set_collision_layer_value(1, false)
	set_collision_mask_value(1, false)
	
	set_collision_layer_value(4, true)



	
