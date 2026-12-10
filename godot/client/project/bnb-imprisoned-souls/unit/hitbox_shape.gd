@icon("uid://beciwjrmhkiw6")
@tool
extends CollisionShape2D
class_name HitboxShape


@export var hitbox_info: HitboxInformation
@export var _타격무시프레임: int = -1


var _entered: Dictionary[Node, Dictionary] = {}


func _init() -> void:
	if Engine.is_editor_hint(): return
	
	disabled = true


func _physics_process(_delta: float) -> void:
	for _obj: Node in _entered:
		var _dur: int = _entered[_obj]["frame"] as int
		if _타격무시프레임 != -1:
			_entered[_obj]["frame"] = _dur - 1
			
			if _entered[_obj]["frame"] == 0:
				_entered.erase(_obj)


func cast() -> Dictionary:
	var _state: Dictionary = {}
	var _hitbox := get_parent() as Hitbox
	
	if !_entered.is_empty():
		for _hurtbox: Hurtbox in _entered:
			var _result := Cast.cast_ray(
				self,
				_hurtbox.get_shape().global_position,
				(_hitbox).collision_mask,
				[_hitbox.get_unit().hurtbox],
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


func _push_obj(obj: Node, frame: int) -> void:
	_entered[obj] = {}
	_entered[obj]["frame"] = frame


func hit(_obj: Node, _frame: int) -> void:
	_push_obj(_obj, _frame)
	_entered[_obj]["count"] = 1


func is_hit(obj: Node) -> bool:
	return _entered.has(obj)


func clear() -> void:
	_entered.clear()
	disabled = true
