extends Camera2D
class_name DebugCamera

const SPEED_STEP: float = 20.
@export var speed: float = 160.


func _enter_tree() -> void:
	Global.debug_toggled.connect(
		func() -> void:
			if Global.debug_mode:
				make_current()
			else:
				pass
	)


func _physics_process(_delta: float) -> void:
	if Global.debug_mode:
		var input := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down").normalized()
		global_position += input * speed * _delta
		
		if Input.is_action_pressed("(debug)camera_speed_up"):
			speed += SPEED_STEP
		elif Input.is_action_pressed("(debug)camera_speed_down"):
			speed -= SPEED_STEP
