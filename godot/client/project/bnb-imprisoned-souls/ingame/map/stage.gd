@icon("uid://dxvrkaq0mw8jg")
extends NPCPath
class_name Stage


@export var z_min: float = 0.
@export var z_max: float = 100.


func is_player() -> bool:
	return get_node_or_null(^"Player") != null


func get_map() -> Map:
	return get_parent() as Map


func add_projectile(_node: Node2D) -> void:
	get_map().add_projectile(_node)


func _process(_delta: float) -> void:
	if is_player():
		sort_units()


func swap(a: Node, b: Node) -> void:
	var a_idx: int = a.get_index()
	var b_idx: int = b.get_index()
	
	move_child(b, a_idx)
	move_child(a, b_idx)


func sort_units() -> Array[PathedUnit]:
	var _arr: Array[PathedUnit] = []
	
	for node: Node in get_children():
		if node is PathedUnit:
			_arr.push_back(node)
	
	_arr.sort_custom(
		func(a: PathedUnit, b: PathedUnit) -> bool:
			var result: bool = a.z_value < b.z_value
			if result:
				swap(a, b)
			return result
	)
	
	return _arr






	
