@tool
extends OptionButton
class_name DataTypeOption


func _init() -> void:
	selected = 0


func get_data_type() -> String:
	return get_item_text(selected)
