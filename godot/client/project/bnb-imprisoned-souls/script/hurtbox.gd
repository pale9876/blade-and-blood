@tool
extends Area2D


func _init() -> void:
	monitoring = false
	monitorable = true
	
	set_collision_layer_value(1, false)
	set_collision_mask_value(1, false)
	
	set_collision_layer_value(2, true)
	set_collision_mask_value(2, true)


func get_companion() -> Node2D: return get_parent() as Node2D
