# title.gd
extends CanvasLayer


#signal turn_offed()


@onready var title_ui: Control = %TitleUI
@onready var gate_screen: GameGateDoor = %GateScreen


func _ready() -> void:
	title_ui.visible = false
	gate_screen.visible = true

	Global.title_entered.connect(
		func () -> void:
			title_ui.visible = true
			gate_screen.visible = false
	)


func get_main_title_viewport() -> SubViewport:
	return get_node(^"%TitleViewport") as SubViewport
