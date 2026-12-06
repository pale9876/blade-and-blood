extends BladeModuleSubState


func enter() -> void:
	var _unit := get_unit()
	var dirtyshot_caster := _unit.hitbox_component.get_hitbox(^"DirtyShot") as HitCaster
	
	_unit.hitbox_component.change_visible(dirtyshot_caster)
	get_anim().play("dirty-shot")
	_duration = full_motion_duration_frame * 0.017


func exit() -> void:
	_duration = 0.
	
	_start_point = 0.
	_destination = 0.


func update(_delta: float) -> void:
	var _unit := get_unit()
	
	if _propel_duration > 0.:
		var _offset: float = get_propel_offset()
		_unit.dash_to(_start_point, _destination, _offset)
	
	_duration -= _delta
	_propel_duration -= _delta

	if _duration == 0.:
		get_state().transit_to_idle()
		return






	
