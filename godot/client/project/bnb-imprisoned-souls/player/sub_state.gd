@icon("uid://bav6hfipt5tol")
extends Node
class_name UnitSubState


signal entered()
signal updated(_delta: float)
signal exited()


func get_anim() -> AnimationPlayer:
	return get_unit().animation_player


func _init() -> void:
	set_process(false)
	set_physics_process(false)


func _enter_tree() -> void:
	get_state().updated.connect(
		func(_delta: float) -> void:
			update(_delta)
	)


# OVERRIDE:
func enter() -> void:
	pass


# OVERRIDE:
func update(_delta: float) -> void:
	pass


# OVERRIDE:
func exit() -> void:
	pass


func get_unit() -> PathedUnit:
	return get_state().get_unit()


func move(_motion: Vector2) -> void:
	get_state().move(_motion)


func play(anim_name: StringName) -> void:
	get_state().get_anim().play(get_anim_lib() + &"/" + anim_name)


func get_anim_lib() -> StringName:
	return get_state().library_name


func change_substate(path: NodePath) -> void:
	var _state := get_state()
	_state.change_substate(_state.get_sub_state(path))


func is_active() -> bool:
	return get_state()._substate == self and get_state().is_active()


func get_state() -> UnitState:
	return get_parent() as UnitState


func get_state_machine() -> LimboHSM:
	return get_state().get_parent() as LimboHSM





	
