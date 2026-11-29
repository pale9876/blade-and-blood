extends HBoxContainer
class_name DataContainer


func _init() -> void:
	size_flags_horizontal = Control.SIZE_EXPAND_FILL


# OVERRIDE
func get_value() -> String:
	return (get_node(^"Value") as LineEdit).text


func set_data_name(_name: String) -> void:
	name = StringName(_name)
	(get_node(^"DataName") as Label).text = _name
