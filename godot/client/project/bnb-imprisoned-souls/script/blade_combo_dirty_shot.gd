extends BladeModuleSubState


func enter() -> void:
	var _unit := get_unit()
	var dirtyshot_caster := _unit.hitbox_component.get_hitbox(^"DirtyShot") as HitCaster
	
	_unit.hitbox_component.change_visible(dirtyshot_caster)
	get_anim().play(&"dirty-shot")
	_duration = full_motion_duration_frame * .017


func exit() -> void:
	clear()


func update(_delta: float) -> void:
	var _unit := get_unit()
	
	if _propel_duration > 0.:
		var _offset: float = get_propel_offset()
		var _moved_point := _unit.dash_to(_start_point, _destination, _offset)
		_unit.motion.x = _moved_point
	else:
		var _motion := _unit.motion.x
		_unit.move(_unit.motion * _delta)
		set_axis_smoothed(0., 6.25)
	
	_duration -= _delta
	_propel_duration -= _delta

	propel_state_updated()

	if _duration == 0.:
		get_state().transit_to_idle()
		return






	
