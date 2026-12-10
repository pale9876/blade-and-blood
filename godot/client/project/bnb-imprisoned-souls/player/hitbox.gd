# player/hitbox.gd
@icon("uid://3njfw3qgjcnf")
@tool
extends Area2D
class_name Hitbox


@export var filter_group: Array[String]


func _init() -> void:
	monitorable = false
	monitoring = true
	
	set_collision_layer_value(1, false)
	set_collision_mask_value(1, false)
	
	set_collision_mask_value(2, true)
	
	if !Engine.is_editor_hint():
		visible = false


func _enter_tree() -> void:
	if Engine.is_editor_hint():
		return
	
	area_shape_entered.connect(_entered)
	area_shape_exited.connect(_exited)
	
	var _unit := get_unit()
	_unit.face_changed.connect(_on_face_changed)


func _on_face_changed(_dir: int) -> void:
	scale.x = float(_dir)


func _entered(_rid: RID, area: Area2D, _area_idx: int, _local_idx: int) -> void:
	if area is Hurtbox:
		var d_unit_collision := area.get_child(_area_idx) as DynamicUnitCollision
		var to_point := d_unit_collision.global_position
		var _check: bool = check_collide(to_point, area)
		
		if _check:
			var _target: PathedUnit = area.get_unit()
			print("Hit")


func _exited(_rid: RID, area: Area2D, _area_idx: int, _local_idx: int) -> void:
	if area is Hurtbox:
		pass


func check_collide(at: Vector2, _cmp: Node2D) -> bool:
	var ray_cast: Dictionary = Cast.cast_ray(
		self, at,
		collision_mask,
		[get_unit().hurtbox.get_rid()],
		true
	)
	
	if ray_cast.is_empty():
		return false
	
	return ray_cast["collider"] == _cmp


func clear() -> void:
	for node: Node in get_children():
		if node is HitboxShape:
			node.clear()


func set_dynamic(
	node_path: NodePath,
	offset: Vector2,
	height: float,
	range: float,
	ratio: float
) -> void:
	var hit_polygon: HitPolygon = get_hitshape(node_path) as HitPolygon
	hit_polygon.offset = offset
	hit_polygon.height = height
	hit_polygon.hit_range = range
	hit_polygon.ratio = ratio


func set_radius(node_path: NodePath, rad: float) -> void:
	var hit_shape: HitboxShape = get_hitshape(node_path)
	(hit_shape.shape as CircleShape2D).set_radius(rad)


func is_hit(node_path: NodePath, _node: Node) -> bool:
	return !(get_node(node_path) as HitboxShape).is_hit(_node)


func get_hitshape(node_path: NodePath) -> HitboxShape:
	return get_node(node_path) as HitboxShape


func get_unit() -> PathedUnit:
	return (get_component().get_companion().get_parent() as PathedUnit)


func get_component() -> HitboxComponent:
	return get_parent() as HitboxComponent


func get_parent_hurtbox_rid() -> RID:
	return get_unit().hurtbox.get_rid()


	
