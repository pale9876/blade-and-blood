extends PathFollow2D
class_name PathedUnit


const DEFAULT_JUMP_TIME: float = .85
const DEFAULT_JUMP_HEIGHT: float = - 95.25
const DEFAULT_JUMP_PEAK: float = .37
const DEFAULT_DASH_DISTANCE: float = 75.
const DASH_DURATION: float = 12
const BREAK_DURAIONT: float = .75

const DEFAULT_GRAVITY: float = 16.27
const MAX_GRAVITY: float = 3300.
const SPEED_TICK: float = 32.5


enum OnWall { LEFT, EMPTY, RIGHT }


signal face_changed()
signal propel(duration_frame: int)
signal shot()


@export var info: UnitInformation
@export var z_value: float = 0.


@onready var sprite_group: SpriteGroup = $VisualCompanion/SpriteGroup
@onready var hsm: StateMachine = $LimboHSM
@onready var visual_companion: Node2D = $VisualCompanion
@onready var animation_player: CrewAnimationPlayer = $CrewAnimationPlayer
@onready var hurtbox: Area2D = $VisualCompanion/Hurtbox
@onready var hitbox_component: HitboxComponent = %HitboxComponent


@onready var name_label: Label = %NameLabel
@onready var state_label: Label = %StateLabel
@onready var sub_state_label: Label = %SubStateLabel


var motion: Vector2
var input_dir: Vector2 = Vector2()
var input_strength: Vector2 = Vector2()
var dash: bool = false
var drop: float = 0.
var kick: bool = false
var attack: bool = false

var face: float = 1.


func emit_propel(_duration_frame: int) -> void:
	propel.emit(_duration_frame)


func emit_shot() -> void:
	shot.emit()


func _init() -> void:
	loop = false
	rotates = false


func _ready() -> void:
	hsm.initialize(self)
	hsm.set_active(true)
	
	name_label.text = (String(info.first_name)\
		+ " " + String(info.last_name))\
		if !info.mosaiced else String(info.mosaiced_name)
	
	state_label.text = hsm.get_active_state().name
	
	hsm.active_state_changed.connect(
		func(_current: LimboState, _prev: LimboState) -> void:
			state_label.text = _current.name
			if _current is UnitState:
				if !_current.substate_is_empty():
					var _first_substate: UnitSubState = _current.get_first_substate()
					sub_state_label.visible = true
					sub_state_label.text = _first_substate.name
				else:
					sub_state_label.text = ""
					sub_state_label.visible = false
	)
	
	hsm.active_substate_changed.connect(
		func(state_name: String) -> void:
			sub_state_label.text = state_name
	)

func change_face(val: float) -> void:
	if face != val and val != 0.:
		var _sign: float = sign(val)
		face = _sign
		sprite_group.change_direction(_sign)
		face_changed.emit()


func dash_to(start_point: float, destination: float, offset: float) -> void:
	var moved_point: float = (destination - start_point) * offset
	progress = start_point + moved_point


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
	_curve.add_point(Vector2(jump_peak + .025, max_height))
	_curve.add_point(
		Vector2(1., 0.), left_tan
	)
	
	return _curve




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
