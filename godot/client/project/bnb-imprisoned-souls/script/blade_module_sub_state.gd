extends UnitSubState
class_name BladeModuleSubState





@export var full_motion_duration_frame: int = 15
@export var propel_force: float = 75.
@export var propel_curve: Curve = Curve.new()
@export var melt_point: int = 11


var freeze: bool = false
var _propel_init: float = 0.
var _propel_duration: float = 0.:
	set(val):
		_propel_duration = maxf(val, 0.)
		var _value := _propel_duration / _propel_init

var _duration: float:
	set(_val):
		_duration = maxf(_val, 0.)

var _start_point: float
var _destination: float


func clear() -> void:
	_duration = 0.
	_start_point = 0.
	_destination = 0.
	_propel_init = 0.
	_propel_duration = 0.


func propel_state_updated() -> void:
	if _propel_duration != 0.:
		var _propel_offset := _propel_duration / _propel_init
		get_state_machine().propel_dur_updated.emit(_propel_offset)
	else:
		get_state_machine().propel_dur_updated.emit(0.)


func _init() -> void:
	if !propel_curve:
		propel_curve = Curve.new()


func _enter_tree() -> void:
	var _unit := get_state().get_state_machine().get_unit()
	
	_unit.propel.connect(
		func(_duration_frame: int) -> void:
			if is_active():
				_propel_init = _duration_frame * .017
				_propel_duration = _propel_init
				_start_point = _unit.progress
				_destination = _unit.progress + _unit.face * propel_force
	)
	
	_unit.shot.connect(
		func() -> void:
			if is_active():
				var caster := _unit.hitbox_component.get_hitbox(^"DirtyShot") as HitCaster
				var _result := caster.cast()
				
				if !_result.is_empty():
					pass
	)



func get_propel_offset() -> float:
	return propel_curve.sample_baked(1. - (_propel_duration / _propel_init))


func reached_melt_point(_delta: float) -> bool:
	return _duration <= (full_motion_duration_frame * _delta) - (melt_point * _delta)


func set_axis_smoothed(final: float, delta: float) -> void:
	var _state := get_state()
	_state.set_axis_smoothed(final, delta)



	
