@icon("res://icon/node/components/icon-comp-person.svg")
@abstract
extends LimboState
class_name DefaultUnitFormState


@export var motion_info: UnitMotionInformation

var _substate: UnitSubState


func has_substate(state_name: String) -> bool:
	return get_node_or_null(NodePath(state_name)) != null


func _init() -> void:
	pass


func get_first_substate() -> UnitSubState:
	return get_child(0) as UnitSubState


func _ready() -> void:
	if get_child_count() > 0:
		_substate = get_first_substate()


func change_sub_state(sub_state: UnitSubState) -> void:
	assert(sub_state, "%s => sub_state 값이 null입니다." % name)
	
	if _substate != null:
		_substate.exit()
	
	_substate = sub_state
	sub_state.enter()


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


func get_state(node_path: NodePath) -> LimboState:
	return get_hsm().get_node(node_path) as LimboState


func get_hsm() -> StateMachine:
	return get_parent() as StateMachine


func get_pathed_unit() -> PathedUnit:
	return get_hsm().get_parent() as PathedUnit


func get_hurtbox() -> Hurtbox:
	return get_pathed_unit().get_hurtbox()


func get_anim() -> MotionLibrary:
	return get_pathed_unit().get_anim()


func play(anim_name: StringName) -> void:
	get_anim().play(motion_info.library_name + &"/" + anim_name)


func get_player() -> Player:
	return get_unit() as Player


func change_state(state: LimboState) -> void:
	get_hsm().change_active_state(state)


func get_unit() -> PathedUnit:
	return agent as PathedUnit


	
