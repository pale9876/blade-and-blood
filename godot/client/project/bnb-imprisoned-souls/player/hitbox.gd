# player/hitbox.gd
@icon("uid://3njfw3qgjcnf")
@tool
extends Area2D
class_name Hitbox



func _init() -> void:
	monitorable = false
	monitoring = true
	
	set_collision_layer_value(1, false)
	set_collision_mask_value(1, false)
	
	set_collision_mask_value(2, true)


func _enter_tree() -> void:
	if is_editing(): return
	
	area_shape_entered.connect(_entered)
	
	var _unit := get_unit()
	_unit.state.face_changed.connect(_on_face_changed)


func _on_face_changed() -> void:
	var _unit := get_unit()
	scale.x = _unit.get_face()


func _exit_tree() -> void:
	if Engine.is_editor_hint(): return
	
	area_shape_entered.disconnect(_entered)
	area_shape_exited.disconnect(_exited)


func _entered(_rid: RID, area: Area2D, _area_idx: int, _local_idx: int) -> void:
	if area is Hurtbox:
		if area.get_owner() == get_component().get_owner(): return


func _exited(_rid: RID, area: Area2D, _area_idx: int, _local_idx: int) -> void:
	if area is Hurtbox:
		pass



func check_collide(to: Node2D) -> bool:
	var _unit := get_unit()
	
	return true



func clear() -> void:
	for node: Node in get_children():
		if node is HitboxShape:
			node.clear()
	hide()


func set_dynamic(node_path: NodePath, offset: Vector2, height: float, range: float, ratio: float) -> void:
	var hit_polygon: HitPolygon = get_hitshape(node_path) as HitPolygon
	hit_polygon.offset = offset
	hit_polygon.height = height
	hit_polygon.hit_range = range
	hit_polygon.ratio = ratio


func set_radius(node_path: NodePath, rad: float) -> void:
	var hit_shape: HitboxShape = get_hitshape(node_path)
	(hit_shape.shape as CircleShape2D).set_radius(rad)


func is_hit(node_path: NodePath) -> bool:
	return !(get_node(node_path) as HitboxShape).result.is_empty()


func get_hitshape(node_path: NodePath) -> HitboxShape:
	return get_node(node_path) as HitboxShape


func get_unit() -> PathedUnit:
	return (get_component().get_parent() as PathedUnit)


func get_component() -> HitboxComponent:
	return get_parent() as HitboxComponent


func is_editing() -> bool:
	return ProjectSettings.get("global/EDITOR_MODE") as bool or Engine.is_editor_hint()
