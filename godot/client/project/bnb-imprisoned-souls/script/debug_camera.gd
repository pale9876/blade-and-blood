extends Camera2D
class_name DebugCamera


const SPEED_STEP: float = 12.


var speed: float = 375.
var _motion: Vector2 = Vector2()


func _process(_delta: float) -> void:
	if is_current():
		var _input_dir: Vector2 = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down").normalized()
		_motion = _motion.move_toward(_input_dir * speed * _delta, 12.25)
		
		if Input.is_action_pressed("(debug)camera_speed_up"):
			speed += SPEED_STEP
		elif Input.is_action_pressed("(debug)camera_speed_down"):
			speed -= SPEED_STEP

		global_position += _motion

	
