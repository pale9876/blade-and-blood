@tool
extends Area2D
class_name HitCaster


@export var filter_group: Array[String]


var _entered: Array[Hurtbox] = []


func check_unit_is_in_group(unit: PathedUnit) -> bool:
	for _g: String in filter_group:
		if unit.is_in_group(_g):
			return true
	
	return false


func clear() -> void:
	_entered.clear()
	visible = false


func _init() -> void:
	if Engine.is_editor_hint(): return

	area_entered.connect(
		func(_area: Area2D) -> void:
			if _area is Hurtbox:
				var _unit: PathedUnit = _area.get_unit()
				if !check_unit_is_in_group(_unit) and _entered.has(_area):
					_entered.push_back(_area)
	)
	
	area_exited.connect(
		func(_area: Area2D) -> void:
			if _area is Hurtbox:
				if _entered.has(_area):
					_entered.erase(_area)
	)


func _enter_tree() -> void:
	if Engine.is_editor_hint():
		return
	
	var _unit := get_unit()
	_unit.face_changed.connect(
		func(_dir: int) -> void:
			scale.x = float(_dir)
	)



func cast() -> Dictionary:
	var _state: Dictionary = {}
	
	if !_entered.is_empty():
		for _hurtbox: Hurtbox in _entered:
			var _result := Cast.cast_ray(
				self,
				_hurtbox.get_shape().global_position,
				get_mask(),
				[get_parent_hurtbox_rid()],
				true
			)
			
			if !_result.is_empty():
				var _obj_id := _result["collider_id"] as int
				var _point := _result["position"] as Vector2
				var _normal := _result["normal"] as Vector2
				var shape_idx := _result["shape"] as int
				_state[_hurtbox] = {
					"hit" : _obj_id == _hurtbox.get_instance_id(),
					"point" : _point,
					"normal" : _normal,
					"shape_idx" : shape_idx
				}

	return _state


func get_mask() -> int:
	return (get_parent() as Hitbox).collision_mask


func get_component() -> Node2D:
	return get_parent() as Node2D


func get_unit() -> PathedUnit:
	return (get_component().get_parent() as VisualCompanion).get_parent() as PathedUnit


func get_parent_hurtbox_rid() -> RID:
	return get_unit().hurtbox.get_rid()




	
