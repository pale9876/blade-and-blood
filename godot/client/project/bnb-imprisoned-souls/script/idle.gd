extends UnitState


func _enter() -> void:
	var _unit := get_unit()
	_unit.animation_player.play(name)


func _update(_delta: float) -> void:
	var _unit := get_unit()
	
	if _unit.motion.x != 0.:
		set_axis_smoothed(0., 12.25)
	
	move(_unit.motion * _delta)
	
	if unit_has_axis_moved():
		change_state(get_state(^"Move"))
		return

	if unit_has_jumped():
		jump()
		return
