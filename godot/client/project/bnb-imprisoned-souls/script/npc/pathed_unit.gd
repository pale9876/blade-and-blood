extends PathFollow2D
class_name PathedUnit


const DEFAULT_JUMP_TIME: float = .85
const DEFAULT_JUMP_HEIGHT: float = - 95.25
const DEFAULT_JUMP_PEAK: float = .37
const DASH_DURATION: float = 5
const DASH_MAGNIFICATION: float = 1.625
const BREAK_DURAIONT: float = .75


const DEFAULT_GRAVITY: float = 16.27
const MAX_GRAVITY: float = 3300.
const SPEED_TICK: float = 32.5


enum OnWall { LEFT, EMPTY, RIGHT }


@export var info: UnitInformation
@export var z_value: float = 0.

@onready var sprite_group: SpriteGroup = $VisualCompanion/SpriteGroup
@onready var hsm: LimboHSM = $LimboHSM
@onready var visual_companion: Node2D = $VisualCompanion
@onready var hurtbox: Area2D = %Hurtbox
@onready var hitbox: HitboxComponent = %Hitbox


var stat: Stat = Stat.new()

var motion: Vector2
var input_dir: Vector2 = Vector2()
var input_strength: Vector2 = Vector2()
var dash: bool = false
var drop: float = 0.
var kick: bool = false
var attack: bool = false


func create_jump_curve(
	right_tan: float, left_tan: float,
	_start: float = .0,
	jump_peak: float = DEFAULT_JUMP_PEAK,
	max_height: float = 1.,
) -> Curve:
	var _curve := Curve.new()
	_curve.max_value = max_height
	
	_curve.add_point(
		Vector2(0., _start), 0., right_tan
	)
	_curve.add_point(Vector2(jump_peak, max_height))
	_curve.add_point(Vector2(jump_peak + .075, max_height))
	_curve.add_point(
		Vector2(1., 0.), left_tan
	)
	
	return _curve


func _init() -> void:
	loop = false
	rotates = false


func get_stage() -> Stage:
	return get_parent() as Stage


func move(_motion: Vector2) -> void:
	progress += _motion.x
	visual_companion.position.y = minf(
		visual_companion.position.y + _motion.y, 0.
	)


func get_real_axis_speed() -> float:
	return SPEED_TICK * info.speed_point


func is_on_wall() -> bool:
	return progress_ratio == 1. or progress_ratio == 0.


func get_jump_height() -> float:
	return DEFAULT_JUMP_HEIGHT


func cast_axis(_axis: float) -> OnWall:
	var _final_pos: float = progress + _axis
	
	if _final_pos < 0.:
		return OnWall.LEFT
	elif _final_pos > (get_parent() as Path2D).curve.get_baked_length():
		return OnWall.RIGHT
	else:
		return OnWall.EMPTY


func is_on_floor() -> bool:
	return visual_companion.position.y == 0.


func has_jumped() -> bool:
	return input_dir.y < 0.


func clear_input() -> void:
	input_dir = Vector2()
	dash = false
	attack = false
	kick = false
