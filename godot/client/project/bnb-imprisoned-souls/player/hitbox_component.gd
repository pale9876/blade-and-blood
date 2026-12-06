# hitbox_component.gd
extends Node2D
class_name HitboxComponent


func _init() -> void:
	for _node: Node in get_children():
		if _node is Node2D:
			_node.visible = false


func clear() -> void:
	for _node: Node in get_children():
		if _node is Hitbox:
			_node.clear()
		elif _node is HitCaster:
			_node.clear()


func get_unit() -> PathedUnit:
	return get_parent() as PathedUnit


func change_visible(_node: Node2D) -> void:
	for _child: Node in get_children():
		if _child is Node2D:
			_child.visible = _child == _node


func get_hitbox(path: NodePath) -> Node2D:
	return get_node_or_null(path)


func has_hitbox(node_path: NodePath) -> bool:
	var node := get_node_or_null(node_path)
	return node is Hitbox


func active(path: NodePath) -> void:
	var hit_area := get_node(path)
	if hit_area is Hitbox:
		hit_area.visible = true
		


func is_hit(hitbox_name: StringName, hitbox_shape_name: StringName) -> bool:
	var hitbox_path: NodePath = NodePath(hitbox_name)
	var hitbox_shape_path: NodePath = NodePath(hitbox_shape_name)
	
	if has_hitbox(hitbox_path):
		var hitbox := get_node(hitbox_path) as Area2D
		var hitbox_shape := hitbox.get_node(hitbox_shape_path) as CollisionObject2D

	return false


func add_hitbox(hitbox: Node2D) -> void:
	add_child(hitbox)


func get_player_hitbox(node_path: NodePath) -> Hitbox:
	return get_node(node_path) as Hitbox


func get_unit_hitbox(node_path: NodePath) -> Area2D:
	return get_node(node_path) as Area2D
