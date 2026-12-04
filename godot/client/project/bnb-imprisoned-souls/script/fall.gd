extends UnitState


func _enter() -> void:
	pass
	

func _update(_delta: float) -> void:
	var _unit := get_unit()
	var _input_dir := _unit.input_dir
	
	set_axis_smoothed(
		_unit.get_real_axis_speed() * _input_dir.x,
		12.27
	)
	
	apply_gravity_smooth(PathedUnit.DEFAULT_GRAVITY)
	
	move(_unit.motion * _delta)
	
	if unit_is_on_floor():
		_unit.motion.y = 0.
		change_state(get_state(^"Idle"))
