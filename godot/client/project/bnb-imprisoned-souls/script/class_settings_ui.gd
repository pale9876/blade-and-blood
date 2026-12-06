extends MarginContainer
class_name ClassSettingsUI


@onready var close_btn: Button = %Close


func _ready() -> void:
	close_btn.button_up.connect(
		func() -> void:
			visible = false
	)
