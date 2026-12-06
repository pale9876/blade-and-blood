@tool
extends GridContainer
class_name StatAttr


@export_range(-5, 5, 1) var _value: int = 0:
	set(val):
		_value = val
		init_val(val)

@onready var attr_name: Label = %AttrName
@onready var progress: GridContainer = %Progress


func init_attr_info(_attr_name: String, val: int) -> void:
	attr_name.text = _attr_name
	init_val(val)



func init_val(val: int) -> void:
	var _fixed_val: int = clampi(val, -5, 5)
	var val_center: int = int(_fixed_val / 2.)
	var from_idx: int = 5 - val_center
	var to_idx: int = 5 + val_center
	
	for i: int in range(from_idx, to_idx):
		if i != 5:
			if i > 5:
				(progress.get_child(i) as ValueCountBox).color = Color.GREEN
			else:
				(progress.get_child(i) as ValueCountBox).color = Color.RED
