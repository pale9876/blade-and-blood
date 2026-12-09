# blade_combo_two.gd
extends BladeModuleSubState


func enter() -> void:
	var _unit := get_unit()
	var blading_hitbox := _unit.hitbox_component.get_hitbox(^"Blading")
	
	_unit.hitbox_component.change_visible(blading_hitbox)
	get_anim().play("blade-two")
	_duration = full_motion_duration_frame * 0.017


func exit() -> void:
	clear()


func update(_delta: float) -> void:
	var _unit := get_unit()
	
	if _propel_duration > 0.:
		var _offset: float = get_propel_offset()
		var _move_speed: float = _unit.dash_to(_start_point, _destination, _offset)
		_unit.motion.x = _move_speed
	else:
		var _motion := _unit.motion.x
		_unit.move(_unit.motion * _delta)
		set_axis_smoothed(0., 6.25)

	_duration -= _delta
	_propel_duration -= _delta

	propel_state_updated()

	var unit_kicked: Dictionary = get_state().unit_attacked()
	var _kick_state := get_state().get_hsm().get_state(^"Kick") as BladeModulableState
	var _is_cooldown: bool = _kick_state.has_cooldown()
	
	if unit_kicked["kick"] and reached_melt_point(_delta) and _kick_state and _is_cooldown:
		if _kick_state.has_substate(^"DirtyShot"):
			get_state().change_state(_kick_state)
			return

	if _duration == 0.:
		get_state().transit_to_idle()
		return

	

	
