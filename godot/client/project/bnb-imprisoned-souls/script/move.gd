extends UnitState


func _enter() -> void:
	pass


func _update(_delta: float) -> void:
	var _unit := get_unit()
	var move_axis := _unit.get_real_axis_speed()
	
	
	set_axis_smoothed(move_axis, 12.27)
	
	move(_unit.motion * _delta)
	unit_change_face(move_axis)
	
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
