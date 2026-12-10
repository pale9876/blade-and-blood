@icon("res://icon/node/components/icon-comp-person.svg")
@abstract
extends LimboState
class_name DefaultUnitFormState


enum StateType {
	IDLE,
	ATTACK,
}


@export var state_type: StateType = StateType.IDLE
@export var motion_info: UnitMotionInformation


var _substate: UnitSubState


func has_substate(path: NodePath) -> bool:
	return get_node_or_null(path) != null


func get_first_substate() -> UnitSubState:
	return get_child(0) as UnitSubState


func substate_is_empty() -> bool:
	return get_child_count() == 0


func _ready() -> void:
	if get_child_count() > 0:
		_substate = get_first_substate()


func _enter() -> void:
	if _substate:
		_substate._enter()


func _update(delta: float) -> void:
	if _substate:
		_substate._update(delta)


func _exit() -> void:
	if _substate:
		_substate._exit()
		_substate = get_first_substate()


func change_substate(sub_state: UnitSubState) -> void:
	if _substate != null:
		_substate._exit()
	
	_substate = sub_state
	sub_state._enter()
	
	get_hsm().active_substate_changed.emit(String(_substate.name))


# OVERRIDE
func _guard() -> bool:
	return true


# OVERRIDE
func _clear() -> void:
	pass


# OVERRIDE
func event(_ev: HitboxInformation, _result: HitResult) -> void:
	pass


# OVERRIDE
func set_hurt_data(_info: HitboxInformation) -> void:
	pass


func get_sub_states() -> Array[UnitSubState]:
	var result: Array[UnitSubState] = []
	for node: Node in get_children():
		if node is UnitSubState:
			result.push_back(node)
	
	return result


func get_sub_state(node_path: NodePath) -> UnitSubState:
	return get_node(node_path) as UnitSubState


func get_state(node_path: NodePath) -> UnitState:
	return get_hsm().get_node(node_path) as UnitState


func get_hsm() -> StateMachine:
	return get_parent() as StateMachine


func get_pathed_unit() -> PathedUnit:
	return get_hsm().get_parent() as PathedUnit


func get_hurtbox() -> Hurtbox:
	return get_pathed_unit().get_hurtbox()


func get_anim() -> AnimationPlayer:
	return get_unit().animation_player


func play(anim_name: StringName) -> void:
	get_anim().play(motion_info.library_name + &"/" + anim_name)


func get_player() -> Player:
	return get_unit() as Player


func change_state(state: LimboState) -> void:
	get_hsm().change_active_state(state)


func get_unit() -> PathedUnit:
	return agent as PathedUnit


	
