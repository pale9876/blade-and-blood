@tool
extends Area2D
class_name FieldObject


func _init() -> void:
	monitorable = true
	monitoring = false

	set_collision_layer_value(1, false)
	set_collision_mask_value(1, false)
	
	set_collision_layer_value(6, true)
	set_collision_mask_value(6, false)

	if Engine.is_editor_hint(): return


# OVERRIDE
func activate() -> void:
	pass


func get_texture() -> Sprite2D:
	return get_node(^"Texture") as Sprite2D


	
