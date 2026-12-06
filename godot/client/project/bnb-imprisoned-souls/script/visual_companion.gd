extends Node2D
class_name VisualCompanion


func _enter_tree() -> void:
	var _unit := get_parent() as PathedUnit
	
	_unit.face_changed.connect(
		func () -> void:
			_unit.hitbox_component.scale.x = float(_unit.face)
	)
