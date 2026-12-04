extends UnitState


func _update(_delta: float) -> void:
	var _unit := get_unit()
	var _input_strength := _unit.input_strength
	
	set_axis_smoothed(
		_unit.get_real_axis_speed() * _input_strength.x,
		12.27
	)
	
	move(_unit.motion * _delta)
	
	if unit_has_jumped():
		jump()
		return
	
	if unit_has_dashed():
		dash()
		return
	
	
	if !unit_has_axis_moved():
		change_state(get_state(^"Idle"))
		return
