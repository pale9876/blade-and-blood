extends UnitState


func _enter() -> void:
	var _unit := get_unit()
	_unit.motion.y = 3300.


func _update(delta: float) -> void:
	var _unit := get_unit()
	move_smooth(_unit.motion, delta)
	
	if unit_is_on_floor():
		change_state(get_state(^"Land"))
		_unit.motion.y = 0.
		return


	
