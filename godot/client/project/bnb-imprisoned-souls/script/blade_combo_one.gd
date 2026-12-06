extends BladeModuleSubState


func enter() -> void:
	var _unit := get_unit()
	var blading_hitbox := _unit.hitbox_component.get_hitbox(^"Blading")
	
	_unit.hitbox_component.change_visible(blading_hitbox)
	get_anim().play("blade-one")
	_duration = full_motion_duration_frame * 0.017


func exit() -> void:
	clear()


func update(_delta: float) -> void:
	var _unit := get_unit()
	var unit_attacked: Dictionary = get_state().unit_attacked()
	
	if _propel_duration > 0.:
		var _offset: float = get_propel_offset()
		_unit.dash_to(_start_point, _destination, _offset)
	
	_duration -= _delta
	_propel_duration -= _delta
	
	if unit_attacked["pressed"] and reached_melt_point(_delta):
		change_substate(^"BladeComboTwo")
		return

	if _duration == 0.:
		get_state().transit_to_idle()
		return


	
