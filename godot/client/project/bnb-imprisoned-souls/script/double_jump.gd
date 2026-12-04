extends UnitState


var _time: float


func _enter() -> void:
	var _unit := get_unit()
	_unit.motion.y = -412.25


func _exit() -> void:
	_time = 0.
	
	var _unit := get_unit()
	_unit.motion.y = 0.


func _update(_delta: float) -> void:
	var _unit := get_unit()
	
	var _axis_strength: float = _unit.input_strength.x

	set_axis_smoothed(
		_unit.get_real_axis_speed() * _axis_strength,
		9.76
	)
	apply_gravity_smooth(17.25)
	move_smooth(_unit.motion, _delta)
	
	if unit_is_on_floor():
		transit_to_idle()
		return
	
	_time += _delta



	
