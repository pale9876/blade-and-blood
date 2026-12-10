extends UnitState


@export var curve: Curve


var move_dir: float = 0.
var _duration: float = 0
var _start_point: float
var _destination: float


func _enter() -> void:
	var _unit := get_unit()
	_start_point = _unit.progress
	_destination = _unit.progress + (_unit.DEFAULT_DASH_DISTANCE + 12.25 * _unit.info.speed_point) * move_dir


func _exit() -> void:
	_duration = 0.
	
	create_cooldown(.75)
	
	var _unit := get_unit()
	var dash_speed: float = _unit.info.speed_point * move_dir * PathedUnit.SPEED_TICK
	_unit.motion.x = dash_speed


func _update(_delta: float) -> void:
	var _unit := get_unit()
	var axis_strength := _unit.input_strength.x
	var dash_duration: float = float(PathedUnit.DASH_DURATION) * 0.016
	var _offset := curve.sample_baked(_duration / dash_duration)
	
	_unit.dash_to(_start_point, _destination, _offset)
	
	if axis_strength == 0. or move_dir != axis_strength:
		transit_to_idle()
		return
	
	if _duration > dash_duration:
		transit_to_idle()
		return
	
	_duration += _delta
