@icon("uid://beciwjrmhkiw6")
@tool
extends CollisionShape2D
class_name HitboxShape


@export var blade_stat: BladeModuleStat
@export var _타격무시프레임: int = -1
var _hit: Dictionary[Node, Dictionary] = {}


func _init() -> void:
	if Engine.is_editor_hint(): return
	
	disabled = true


func _physics_process(delta: float) -> void:
	for _obj: Node in _hit:
		var _dur: int = _hit[_obj]["frame"] as int
		if _타격무시프레임 != -1:
			_hit[_obj]["frame"] = _dur - 1
			
			if _hit[_obj]["frame"] == 0:
				_hit.erase(_obj)


func _push_obj(obj: Node, frame: int) -> void:
	_hit[obj] = {}
	_hit[obj]["frame"] = frame


func hit(_obj: Node, _frame: int) -> void:
	_push_obj(_obj, _frame)
	_hit[_obj]["count"] = 1


func is_hit(obj: Node) -> bool:
	return _hit.has(obj)


func clear() -> void:
	_hit.clear()
	disabled = true
	visible = false
