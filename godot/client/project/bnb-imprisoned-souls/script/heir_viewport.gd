@tool
extends SubViewport
class_name MainHeirViewport


@export var filters: Array[Shader] = []


func _init() -> void:
	if Engine.is_editor_hint():
		size = get_project_viewport_size()


func _enter_tree() -> void:
	for _shader: Shader in filters:
		pass


func get_project_viewport_size() -> Vector2:
	return Vector2(
		ProjectSettings.get("display/window/size/viewport_width"),
		ProjectSettings.get("display/window/size/viewport_height")
	)


func create_filter(shader: Shader) -> void:
	var container := SubViewportContainer.new()
	container.name = &"SubViewportContainer"
	var viewport := MainHeirViewport.new()
	viewport.name = &"GameViewport"
	var rect := FilterRect.new()
	rect.name = &"FilterRect"
	
	self.name = &"MainHeirViewport"
	
	add_child(container)
	container.add_child(viewport)
	add_child(rect)

	var root_node := get_tree().edited_scene_root
	container.owner = root_node
	viewport.owner = root_node
	rect.owner = root_node
	
	container.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	rect.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	
	move_party(viewport)


func delete_filter(path: NodePath) -> void:
	if name == &"GameViewport":
		printerr("게임 뷰포트는 이 기능으로 삭제할 수 없습니다.")
		return
	
	var root_node: Node = get_tree().edited_scene_root
	var container: Node = get_child(0)
	var filter: Node = get_child(1)
	
	var vp: Node = container.get_child(0)
	container.remove_child(vp)
	
	var p_vp := get_parent()
	p_vp.add_child(vp)
	vp.owner = root_node
	
	container.queue_free()
	filter.queue_free()
	queue_free()


func has_party() -> bool:
	return has_node(^"Party")


func move_party(to: Node) -> void:
	var party := get_party()
	party.reparent(to)


func get_party() -> Node:
	return get_node(^"%Party")


	
