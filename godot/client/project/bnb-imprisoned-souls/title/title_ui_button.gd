# title_ui_button.gd
@tool
extends SoundButton


func _init() -> void:
	super()
	
	if Engine.is_editor_hint(): return
	
	mouse_entered.connect(
		func() -> void:
			pass
	)
	
	mouse_exited.connect(
		func() -> void:
			pass
	)

	
