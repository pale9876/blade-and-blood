@tool
extends PathedUnit
class_name Player


const INPUT_POSTPONE: int = 5


var _postpone: int = 0


func spawn_projectile(_scene: PackedScene, _pos: Vector2) -> void:
	var _projectile := _scene.instantiate() as Node2D
	var _stage := get_stage()
	_projectile.global_position = _pos
	_stage.add_projectile(_projectile)


func _init() -> void:
	super()
	
	if !Engine.is_editor_hint():
		Global.player = self


func _enter_tree() -> void:
	if Engine.is_editor_hint(): return
	
	get_stage().add_child.call_deferred(Global.player_camera)


func _exit_tree() -> void:
	if Engine.is_editor_hint(): return
	
	get_stage().remove_child.call_deferred(Global.player_camera)


func _ready() -> void:
	super()


func _physics_process(_delta: float) -> void:
	super(_delta)
	
	if Engine.is_editor_hint(): return
	
	if _postpone == 0:
		clear_input()
	
	var _axis_dir := Input.get_action_strength("right")\
		- Input.get_action_strength("left")
	input_dir.x = _axis_dir
	
	drop = Input.get_action_strength("down")

	input_strength = Vector2(
		_axis_dir,
		- Input.get_action_strength("jump")
	)

	# 인풋 체커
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


	if _postpone > 0:
		_postpone = maxi(0, _postpone - 1)




	
