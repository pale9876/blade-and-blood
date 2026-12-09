@icon("uid://cx1l1odpxygro")
@tool
extends PathFollow2D
class_name PathedUnit


const MARGIN_COLOR: Color = Color(1.0, 0.0, 1.0, 1.0)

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

signal face_changed(dir: int)
signal propel(duration_frame: int)
signal shot()

signal invincible(toggle: bool)
signal 맵_끝에_다다름(_dir: float)


@export var info: UnitInformation
@export var z_value: float = 0.
@export_range(8., 512, 1.) var margin: float = 32.:
	set(_val):
		margin = clampf(_val, 8., 512.)
		queue_redraw()

# Unique
@onready var sprite_group: SpriteGroup = %SpriteGroup
@onready var hurtbox: Hurtbox = %Hurtbox
@onready var hitbox_component: HitboxComponent = %HitboxComponent
@onready var name_label: Label = %NameLabel
@onready var state_label: Label = %StateLabel
@onready var sub_state_label: Label = %SubStateLabel
@onready var propel_frame_progress: ProgressBar = %PropelFrameProgress

@onready var hsm: StateMachine = $StateMachine
@onready var visual_companion: Node2D = $VisualCompanion
@onready var animation_player: CrewAnimationPlayer = $CrewAnimationPlayer
@onready var health_state: HealthState = $HealthState

var motion: Vector2
var input_dir: Vector2 = Vector2()
var input_strength: Vector2 = Vector2()
var dash: bool = false
var drop: float = 0.
var kick: bool = false
var attack: bool = false

var face: float = 1.
var _on_wall: bool = false


func emit_propel(_duration_frame: int) -> void:
	propel.emit(_duration_frame)


func emit_shot() -> void:
	shot.emit()


func make_invincible(_toggle: bool = true) -> void:
	invincible.emit(_toggle)


func cast_motion(
	_collision_shape: CollisionShape2D,
	_motion: Vector2,
	_mask: int
) -> void:
	var _cast := Cast.cast_shape(
		_collision_shape,
		global_position + _motion,
		_mask,
		[]
	)


func _init() -> void:
	loop = false
	rotates = false
	
	if Engine.is_editor_hint():
		set_process(false)
		set_physics_process(false)


func _ready() -> void:
	if Engine.is_editor_hint(): return
	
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
	
	hsm.propel_dur_updated.connect(
		func(_value: float) -> void:
			propel_frame_progress.value = _value
	)
	
	hsm.active_substate_changed.connect(
		func(state_name: String) -> void:
			sub_state_label.text = state_name
	)
	
	health_state.death.connect(
		func () -> void:
			pass
	)
	
	health_state.damaged.connect(
		func () -> void:
			pass
	)
	
	health_state.healed.connect(
		func () -> void:
			pass
	)


func _process(delta: float) -> void:
	if Engine.is_editor_hint():
		return
	
	


func _physics_process(_delta: float) -> void:
	if Engine.is_editor_hint():
		return
	
	var _motion: float = input_strength.x * info.speed_point * PathedUnit.SPEED_TICK * _delta
	var _onwall := is_on_wall()
	var _cast: int = cast_axis(_motion)
	
	if _on_wall != _onwall:
		_on_wall = _onwall
		if _cast != 0:
			맵_끝에_다다름.emit(_cast)
	
	if _onwall and _cast != 0:
		motion.x = 0.


func _draw() -> void:
	if !Engine.is_editor_hint(): return
	
	var min_x: float = - margin
	var max_x: float = margin
	
	draw_circle(Vector2(min_x, 0.), 3., MARGIN_COLOR, true)
	draw_circle(Vector2(max_x, 0.), 3., MARGIN_COLOR, true)


func change_face(val: float) -> void:
	var _sign: float = sign(val)
	if face != val and val != 0.:
		face = _sign
		face_changed.emit(int(_sign))


func dash_to(start_point: float, destination: float, offset: float) -> float:
	var moved_point: float = (destination - start_point) * offset
	progress = clampf(start_point + moved_point, margin, get_path_length() - margin)
	return destination - start_point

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
	progress = clampf(progress + _motion.x, margin, get_path_length() - margin)
	
	visual_companion.position.y = minf(
		visual_companion.position.y + _motion.y, 0.
	)


func get_real_axis_speed() -> float:
	return SPEED_TICK * info.speed_point * input_strength.x


func is_on_wall() -> bool:
	return 왼쪽_끝() or 오른쪽_끝()


func 왼쪽_끝() -> bool:
	return progress <= margin


func 오른쪽_끝() -> bool:
	return progress >= get_path_length() - margin


func get_jump_height() -> float:
	return DEFAULT_JUMP_HEIGHT


func get_path_length() -> float:
	return get_stage().curve.get_baked_length()


func cast_axis(_axis: float) -> int:
	var _final_pos: float = progress + _axis
	var _total_length: = get_path_length()
	
	if _final_pos < margin:
		return -1
	elif _final_pos > _total_length - margin:
		return 1
	else:
		return 0


func is_on_floor() -> bool:
	return visual_companion.position.y == 0.


func has_jumped() -> bool:
	return input_dir.y < 0.


func clear_input() -> void:
	input_dir = Vector2()
	dash = false
	attack = false
	kick = false
