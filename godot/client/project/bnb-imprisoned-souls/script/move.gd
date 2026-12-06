extends UnitState


func _enter() -> void:
	pass


func _update(_delta: float) -> void:
	var _unit := get_unit()
	var axis_strength := _unit.input_strength.x
	
	set_axis_smoothed(
		_unit.get_real_axis_speed() * axis_strength,
		12.27
	)
	
	move(_unit.motion * _delta)
	unit_change_face(axis_strength)
	
	if unit_has_jumped():
		jump()
		return
	
	var dash_state := get_state(^"Dash")
	if unit_has_dashed() and dash_state.has_cooldown():
		dash()
		return
	
	if !unit_has_axis_moved():
		change_state(get_state(^"Idle"))
		return
