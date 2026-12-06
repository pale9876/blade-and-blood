extends CenterContainer
class_name TitleOptionPageContainer


@export var index: int = 0:
	set(_idx):
		index = clampi(_idx, 0, get_child_count())
		if get_child_count() > 0:
			_index_changed()


@onready var profile: SoundButton = %Profile
@onready var sp_back_btn: SoundButton = $SecondPage/Back


func _index_changed() -> void:
	var _child_count := get_child_count()
	if _child_count > 0:
		for i: int in _child_count:
			(get_child(i) as Control).visible = index == i


func _ready() -> void:
	_index_changed()
	
	profile.button_up.connect(
		func() -> void:
			index = 1
	)
	
	sp_back_btn.button_up.connect(
		func() -> void:
			index -= 1
	)


func _gui_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		index -= 1


	
