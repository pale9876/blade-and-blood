extends HBoxContainer
class_name AchievementAttr


@export var achieve_info: AchievementInformation:
	set = set_info

var _achievement_name: Label
var _complete_state: CheckBox


func set_info(_res: AchievementInformation) -> void:
	if _res != null:
		achieve_info = _res
		_achievement_name.name = _res.name
		_achievement_name.text = String(_res.name)
		_complete_state.button_pressed = _res.state
		
		if _res.state:
			_complete_state.text = "Completed"
		
		_res.changed.connect(
			func() -> void:
				_achievement_name.name = _res.name
				_complete_state.button_pressed = _res.state
		)


func _init() -> void:
	_achievement_name = Label.new()
	_achievement_name.name = &"AchievementName"
	_achievement_name.name = "AchievementName"
	_achievement_name.size_flags_horizontal = Control.SIZE_EXPAND
	_achievement_name.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
	add_child(_achievement_name)
	
	_complete_state = CheckBox.new()
	_complete_state.disabled = true
	_complete_state.name = &"CompleteState"
	_complete_state.button_pressed = false
	_complete_state.size_flags_horizontal = Control.SIZE_SHRINK_END
	_complete_state.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_RIGHT)
	add_child(_complete_state)
