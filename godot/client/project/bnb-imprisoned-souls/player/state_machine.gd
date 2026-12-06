# state_machine.gd
extends LimboHSM
class_name StateMachine


signal active_substate_changed(_substate: String)


# CONST EV
const EV_REVERT: StringName = &"revert"


func get_states_from_category(category_path: NodePath) -> Array[LimboState]:
	assert(get_node(category_path) is CategoryComment)
	var result: Array[LimboState] = []
	var category: LimboState = get_node(category_path)
	
	var idx: int = category.get_index() + 1
	var _state := get_child(idx) as LimboState
	
	while _state is not CategoryComment:
		result.push_back(_state)
		idx += 1
		_state = get_child(idx) as LimboState
	
	return result


func has_blade_state() -> bool:
	return get_active_state().name in [
		&"Attack",
		&"FrontAttack",
		&"DownAttack",
		&"JumpAttack",
		&"Kick"
	]


func on_floor_state_enable(_state: UnitState) -> bool:
	return get_unit().is_on_floor() and _state.has_cooldown()


func _ready() -> void:
	updated.connect(
		func (_delta: float) -> void:
			var _attacked := unit_attacked()
			var _kicked := unit_kicked()
			var _attack_state := get_state(^"Attack")
			
			if _attacked["pressed"] and on_floor_state_enable(_attack_state):
				current_state().change_state(_attack_state)
				received_input()
	)

func received_input() -> void:
	var _unit := get_unit()
	_unit.clear_input()

func unit_attacked() -> Dictionary:
	var _unit := get_unit()
	var _result: Dictionary = {}
	var _input_strength := _unit.input_strength
	var _pressed := _unit.attack
	
	_result["input_strength"] = _input_strength
	_result["pressed"] = _pressed
	
	return _result


func unit_kicked() -> Dictionary:
	var _unit := get_unit()
	var _result: Dictionary = {}
	var _input_strength := _unit.input_strength
	var _pressed := _unit.kick
	
	_result["input_strength"] = _input_strength
	_result["pressed"] = _pressed
	
	return _result


func has_state(node_path: String) -> bool:
	return get_node_or_null(node_path) != null


func current_state() -> UnitState:
	return get_active_state() as UnitState


func get_active_states() -> Array[PlayerActive]:
	var result: Array[PlayerActive] = []
	var category: LimboState = get_node(^"#ActState")
	var start_idx: int = category.get_index() + 1
	var last_idx: int = get_children().size()
	
	result.resize(last_idx - start_idx)
	
	for i: int in range(last_idx - start_idx):
		result[i] = get_child(start_idx + i) as PlayerActive

	return result


func get_unit() -> PathedUnit:
	return get_parent() as PathedUnit


func get_player() -> Player:
	return get_unit() as Player


func get_input_vec() -> Vector2:
	return InputState.get_input_vector()


func get_body_velocity() -> Vector2:
	return get_unit().velocity


func get_state(state_name: NodePath) -> UnitState:
	return get_node(state_name) as UnitState


func revert() -> bool:
	return dispatch(EV_REVERT)
