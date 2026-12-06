extends UnitState


var _time: float
var _short: bool = false
var _passed_highest: bool = false
var _curve: Curve


func _enter() -> void:
	if !_curve:
		_curve = get_unit().create_jump_curve(5.25, -5.25)


func _exit() -> void:
	_time = 0.
	_short = false
	_passed_highest = false
	get_unit().motion.y = 0.


func _update(_delta: float) -> void:
	var _unit := get_unit()
	var _axis_strength: Vector2 = _unit.input_strength
	var _y_input_strength: float = _unit.input_strength.y

	var _offset: float = _time / PathedUnit.DEFAULT_JUMP_TIME
	var _max_height: float = PathedUnit.DEFAULT_JUMP_HEIGHT
	var _curve_y_val := _curve.sample_baked(_offset)
	var _height: float = _curve_y_val * _max_height
	
	if _y_input_strength == 0. and _offset < PathedUnit.DEFAULT_JUMP_PEAK * .85:
		_short = true
	
	set_axis_smoothed(
		_unit.get_real_axis_speed() * _axis_strength.x,
		9.275
	)
	
	move_smooth(_unit.motion, _delta)
	
	if _short:
		apply_gravity_smooth(17.25)
	else:
		_unit.visual_companion.position.y = _height


	if _short:
		if unit_is_on_floor():
			transit_to_idle()
			return
	else:
		if _offset >= 1.:
			transit_to_idle()
			return
		
		if _unit.input_dir.y < 0.:
			var _d_jump_state := get_state(^"DoubleJump")
			received_input()
			change_state(_d_jump_state)
			return
	
	_time += _delta
