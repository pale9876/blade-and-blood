@tool
extends Button
class_name FilePathButton


@export var path: String = "":
	set(val):
		path = val
		if !path.is_empty():
			text = path
		else:
			text = "<Select Image>"


func _init() -> void:
	pass
