# stat_attr_container.gd
extends VBoxContainer
class_name StatAttrContainer


# Import
const STAT_ATTR_CONTAINER_SCENE: PackedScene = preload("uid://d24iarmhmflnu")


func set_attr(attr_name: String, val: int) -> void:
	var _container := STAT_ATTR_CONTAINER_SCENE.instantiate() as StatAttr
	add_child(_container)
	_container.init_attr_info(attr_name, val)


func clear() -> void:
	for _node: Node in get_children():
		_node.queue_free()
