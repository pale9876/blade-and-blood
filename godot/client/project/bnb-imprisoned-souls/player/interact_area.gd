@tool
extends Area2D
class_name InteractArea



func _init() -> void:
	monitorable = false
	monitoring = true
	
	set_collision_mask_value(1, false)
	set_collision_layer_value(1, false)
	
	set_collision_mask_value(5, true)
	
	if Engine.is_editor_hint(): return
	
	area_entered.connect(_entered)


func _enter_tree() -> void:
	var _unit := get_unit()
	
	_unit.face_changed.connect(
		func(dir: int) -> void:
			scale.x = float(dir)
	)


func _entered(area: Area2D) -> void:
	if area is FieldItem:
		pass



func get_companion() -> Node2D:
	return get_parent() as Node2D


func get_unit() -> PathedUnit:
	return get_companion().get_parent() as PathedUnit


	
