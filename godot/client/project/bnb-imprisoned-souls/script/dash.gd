extends UnitState


var move_dir: float = 0.
var _duration: int = 0


func _enter() -> void:
	var _unit := get_unit()


func _exit() -> void:
	_duration = 0
	
	var _unit := get_unit()
	var dash_speed: float = _unit.info.speed_point * move_dir * PathedUnit.SPEED_TICK * PathedUnit.DASH_MAGNIFICATION
	_unit.motion.x = dash_speed


func _update(_delta: float) -> void:
	var _unit := get_unit()
	var axis_strength := _unit.input_strength.x
	var dash_speed: float = _unit.info.speed_point * move_dir * PathedUnit.SPEED_TICK * PathedUnit.DASH_MAGNIFICATION
	move(Vector2(dash_speed * _delta, 0.))
	
	if axis_strength == 0. or move_dir != axis_strength:
		transit_to_idle()
		return
	
	
	if _duration > PathedUnit.DASH_DURATION:
		transit_to_idle()
		return
	
	_duration += 1
