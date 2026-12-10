# player_camera.gd
extends Camera2D
class_name PlayerCamera


const MAX_SIGHT: float = 475.
const MIN_SIGHT: float = 125.
const DEFAULT_TIME_SCALE: float = 2.25
const MAX_CURVE: float = .127
const MIN_CURVE: float = .0625


var follow_speed: float = 100. # px/sec
var _within: Array[Node2D] = []

var time_scale: float = 2.25
var force: Vector2 = Vector2()
var time: float = 0.


func push_target(_target: Node2D) -> void:
	if !_within.has(_target):
		_within.push_back(_target)
		


func pop_target(_target: Node2D) -> void:
	if _within.has(_target):
		_within.erase(_target)


func _init() -> void:
	offset = Vector2(0., -122.5)


func _enter_tree() -> void:
	var player := get_player()
	push_target(player)
	global_position = player.global_position
	
	set_camera_limit()
	make_current()


func _exit_tree() -> void:
	var player := get_player()
	pop_target(player)


func _process(_delta: float) -> void:
	var _target_point: Vector2
	
	if _within.size() < 2:
		var _target := _within[0] as PathedUnit
		var target_face := _target.face
		var _sight_point := Vector2(
				_target.global_position.x + (target_face * MIN_SIGHT),
				_target.global_position.y
		)
		_target_point = _sight_point
		
		var _dist: float = global_position.distance_to(_target_point)
		var _f_curve: float = MIN_CURVE
		if _dist > MIN_SIGHT:
			var _offset: float = clampf(_dist, MIN_SIGHT, MAX_SIGHT) / MAX_SIGHT
			_f_curve = clampf(MAX_CURVE * _offset, MIN_CURVE, MAX_CURVE)
		_target_point = global_position.lerp(_sight_point, _f_curve)
	else:
		var center: Vector2 = get_center_within()
		var progress: float = minf(225. / global_position.distance_to(center), 3.)
		zoom = zoom.move_toward(progress * Vector2.ONE , 10. )
	
	global_position = _target_point


func _physics_process(delta: float) -> void:
	if time > 0.:
		force = - force
		
		offset = offset.lerp(force, randf_range(.125, .225))
		force = force.lerp(Vector2(), randf_range(.095, .225))
		time = maxf(0., time - (delta * time_scale))


func get_center_within() -> Vector2:
	var n: int = _within.size() + 1
	var total: Vector2 = Vector2()
	for point: Node2D in _within:
		total += point.global_position
	var result := total / n 
	
	return result


func shake(_force: Vector2, _time: float) -> void:
	force = _force
	time = _time


func get_player() -> Player:
	return Global.player



func set_camera_limit() -> void:
	var _path := (get_parent() as Stage).curve
	
	var _start := _path.get_point_position(0).x
	var _end := _path.get_point_position(1).x
	
	limit_left = int(_start)
	limit_right = int(_end)


	
