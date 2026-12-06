extends DefaultUnitFormState
class_name UnitState


var _cooldown: bool = true


func has_cooldown() -> bool:
	return _cooldown


func create_cooldown(_duration: float) -> void:
	_cooldown = false
	
	var _cooldown_timer := TSTimer.new()
	_cooldown_timer.name = &"CooldownTimer"
	_cooldown_timer.timeout.connect(
		func() -> void:
			_cooldown = true
			_cooldown_timer.queue_free()
	)
	
	add_child(_cooldown_timer)
	_cooldown_timer.start(_duration)


func unit_attacked() -> Dictionary:
	return get_state_machine().unit_attacked()


func unit_kicked() -> Dictionary:
	return get_state_machine().unit_kicked()


func get_state_machine() -> StateMachine:
	return get_parent() as StateMachine


func move(_motion: Vector2) -> void:
	get_unit().move(_motion)


func move_smooth(_motion: Vector2, _delta: float) -> void:
	get_unit().move(_motion * _delta)


func unit_has_jumped() -> bool:
	return get_unit().input_dir.y < 0.


func unit_has_dashed() -> bool:
	return get_unit().dash


func transit_to_idle() -> void:
	if unit_has_axis_moved():
		change_state(get_state(^"Move"))
	else:
		change_state(get_state(^"Idle"))


func unit_is_on_floor() -> bool:
	return get_unit().is_on_floor()


func unit_change_face(val: float) -> void:
	get_unit().change_face(val)


func unit_has_axis_moved() -> bool:
	var _input_strength := get_unit().input_strength
	return _input_strength.x != 0.



func jump() -> void:
	change_state(get_state(^"Jump"))
	received_input()


func attack() -> void:
	received_input()
	var _attack_state := get_state(^"Attack")
	change_state(_attack_state)


func dash() -> void:
	var _unit := get_unit()
	var _strength: float = _unit.input_strength.x
	var dash_state := get_state(^"Dash")
	dash_state.move_dir = _strength
	change_state(dash_state)
	received_input()


func received_input() -> void:
	var _unit := get_unit()
	_unit.clear_input()


func set_axis_smoothed(final: float, delta: float) -> void:
	var unit := get_unit()
	unit.motion.x = move_toward(unit.motion.x, final, delta)


func apply_gravity_smooth(_delta: float) -> void:
	var unit := get_unit()
	unit.motion.y = move_toward(unit.motion.y, PathedUnit.MAX_GRAVITY, _delta)


func get_bb_var(var_name: StringName) -> Variant:
	return get_bb().get_var(var_name)


func set_bb_var(var_name: StringName, value: Variant) -> void:
	get_bb().set_var(var_name, value)


func get_bb() -> Blackboard:
	return get_state_machine().get_unit().bt.blackboard


func get_sprite() -> AnimatedSprite2D:
	return get_state_machine().get_unit().get_sprite()


func set_suffix(value: StringName) -> void:
	set_bb_var(&"suffix", value)


func get_suffix() -> StringName:
	var result := get_bb_var(&"suffix") as StringName
	set_bb_var(&"suffix", &"")
	return result
