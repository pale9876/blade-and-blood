# state_machine.gd
extends LimboHSM
class_name StateMachine


signal active_substate_changed(_substate: String)
signal propel_dur_updated(_val: float)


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


func get_anim() -> CrewAnimationPlayer:
	return get_unit().animation_player


func unit_is_battle_enable() -> bool:
	var _unit := get_unit()
	return _unit.info.chara_class in [
				UnitInformation.CharacterClass.OFFICER,
				UnitInformation.CharacterClass.CIVILIAN,
				UnitInformation.CharacterClass.SUBJECT,
			]


func _ready() -> void:
	updated.connect(
		func (_delta: float) -> void:
			var _unit := get_unit()
			
			if unit_is_battle_enable():
				return
			
			var _attacked: Dictionary = unit_attacked()
			var _attack_state := get_state(^"Attack")
			var _kick_state := get_state(^"Kick")
			
			var _axis := get_unit().input_strength
			var atk_pressed := _attacked["attack"] as bool
			var kick_pressed := _attacked["kick"] as bool
			var _current_state := get_active_state()
			if _axis.x == 0:
				if atk_pressed:
					if on_floor_state_enable(_attack_state) and _current_state.name in [&"Move", &"Idle"]:
						current_state().change_state(_attack_state)
						received_input()
				if kick_pressed:
					if on_floor_state_enable(_attack_state) and _current_state.name in [&"Move", &"Idle"]:
						current_state().change_state(_kick_state)
						received_input()
			
			
			if get_active_state().name == &"DoubleJump":
				if _axis.y == 1 and _unit.has_jumped():
					
					received_input()
	)


func received_input() -> void:
	var _unit := get_unit()
	_unit.clear_input()


func unit_attacked() -> Dictionary:
	var _unit := get_unit()
	var _result: Dictionary = {}
	var attack_pressed := _unit.attack
	var kick_pressed := _unit.kick
	
	_result["attack"] = attack_pressed
	_result["kick"] = kick_pressed
	
	return _result


func has_state(node_path: String) -> bool:
	return get_node_or_null(node_path) != null


func current_state() -> UnitState:
	return get_active_state() as UnitState


func get_unit() -> PathedUnit:
	return get_parent() as PathedUnit


func get_player() -> Player:
	return get_unit() as Player


func get_input_vec() -> Vector2:
	return InputState.get_input_vector()


func get_body_velocity() -> Vector2:
	return get_unit().velocity


func get_state(path: NodePath) -> UnitState:
	return get_node_or_null(path) as UnitState


func revert() -> bool:
	return dispatch(EV_REVERT)
