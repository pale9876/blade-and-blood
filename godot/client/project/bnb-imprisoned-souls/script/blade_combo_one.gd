# blade_combo_one.gd
extends BladeModuleSubState


func enter() -> void:
	var _unit := get_unit()
	var _hitbox_component := _unit.hitbox_component
	var blading_hitbox := _hitbox_component.get_hitbox(^"Blading")
	
	_hitbox_component.change_visible(blading_hitbox)
	get_anim().play("blade-one")
	_duration = full_motion_duration_frame * 0.017


func exit() -> void:
	clear()
	
	var _unit := get_unit()
	var _hitbox_component := _unit.hitbox_component
	var blading_hitbox := _hitbox_component.get_hitbox(^"Blading") as Hitbox
	
	var hitbox_shape := blading_hitbox.get_hitshape("One")
	hitbox_shape.clear()


func update(_delta: float) -> void:
	var _unit := get_unit()
	var unit_attacked: Dictionary = get_state().unit_attacked()
	
	if _propel_duration > 0.:
		var _offset: float = get_propel_offset()
		var _moved_point: float = _unit.dash_to(_start_point, _destination, _offset)
		_unit.motion.x = _moved_point
	else:
		var _motion := _unit.motion.x
		_unit.move(_unit.motion * _delta)
		set_axis_smoothed(0., 6.25)
	
	_duration -= _delta
	_propel_duration -= _delta
	
	propel_state_updated()
	
	if unit_attacked["attack"] and reached_melt_point(_delta):
		change_substate(^"BladeComboTwo")
		return

	if _duration == 0.:
		get_state().transit_to_idle()
		return


	
