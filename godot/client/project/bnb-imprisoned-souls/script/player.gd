extends PathedUnit
class_name Player


const INPUT_POSTPONE: int = 5


@onready var name_label: Label = %NameLabel
@onready var state_label: Label = %StateLabel


var _postpone: int = 0



func _init() -> void:
	super()
	Global.player = self


func _ready() -> void:
	name_label.text = (String(info.first_name) + " " + String(info.last_name)) if !info.mosaiced else info.mosaiced_name
	
	state_label.text = hsm.get_active_state().name
	hsm.active_state_changed.connect(
		func(_current: LimboState, _prev: LimboState) -> void:
			state_label.text = _current.name
	)


func _physics_process(_delta: float) -> void:
	if _postpone == 0: clear_input()
	
	var _axis_dir := Input.get_action_strength("right")\
		- Input.get_action_strength("left")

	drop = Input.get_action_strength("down")

	input_strength = Vector2(
		_axis_dir,
		- Input.get_action_strength("jump")
	)
	
	if Input.is_action_just_pressed("jump"):
		input_dir.y = -1.
		_postpone = INPUT_POSTPONE
	
	if Input.is_action_just_pressed("dash"):
		dash = 1
		_postpone = INPUT_POSTPONE
	
	if Input.is_action_just_pressed("attack"):
		attack = true
		_postpone = INPUT_POSTPONE
	
	if Input.is_action_just_pressed("kick"):
		kick = true
		_postpone = INPUT_POSTPONE
	
	input_dir.x = _axis_dir
	
	var _motion: float = _axis_dir * info.speed_point * PathedUnit.SPEED_TICK * _delta
	
	if is_on_wall() and cast_axis(_motion) != OnWall.EMPTY:
		motion.x = 0.
	
	if _postpone > 0:
		_postpone = maxi(0, _postpone - 1)




	
