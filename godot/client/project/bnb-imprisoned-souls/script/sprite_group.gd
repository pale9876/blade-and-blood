extends Node2D
class_name SpriteGroup


@export var _cursor: String
var _direction: float = 1.


func _ready() -> void:
	get_unit().face_changed.connect(change_direction)


func get_unit() -> PathedUnit:
	return (get_parent() as VisualCompanion).get_parent() as PathedUnit


func change_sprite(path: String) -> void:
	if !has_node(path):
		printerr("해당 노드가 존재하지 않습니다.")
		return
	
	var _sprite := get_node(NodePath(path)) as DirectionSpriteModuler
	_cursor = path
	_sprite.direction = int(_direction)
	
	for _node: Node in get_children():
		if _node is DirectionSpriteModuler:
			_node.visible = _sprite == _node


func change_direction(val: float) -> void:
	_direction = val
	var _sprite := get_node(NodePath(_cursor)) as DirectionSpriteModuler
	_sprite.direction = int(_direction)
