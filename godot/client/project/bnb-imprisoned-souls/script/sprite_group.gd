@tool
extends Node2D
class_name SpriteGroup


@export var _cursor: Node2D = null


func change_sprite(path: NodePath) -> void:
	if !has_node(path):
		printerr("해당 노드가 존재하지 않습니다.")
		return

	

		
		
