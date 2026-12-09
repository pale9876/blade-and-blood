extends PanelContainer
class_name GameModeSettingsUI


const TRAINING_CENTER: PackedScene = preload("uid://ccd41t1qrjttn")


@onready var map_title_name: Label = %MapTitleName
@onready var map_preview: TextureRect = %MapPreview
@onready var map_select_container: VBoxContainer = %MapSelectContainer

@onready var back: Button = %Back
@onready var play: Button = %Play


var _cursor: Dictionary = {}


func _init() -> void:
	visible = false


func _ready() -> void:
	for _node: Node in map_select_container.get_children():
		var map_btn := _node as MapSelectButton
		map_btn.pressed.connect(selected_map_changed.bind(map_btn))
	
	
	play.button_up.connect(
		func () -> void:
			var is_map: bool = false
			
			if _cursor.has("map"):
				if _cursor["map"].has("scene"):
					is_map = true
				else:
					printerr(_cursor["map"]["name"], " => 해당 맵 씬 데이터가 존재하지 않습니다.")
			
			if is_map:
				Global.game_started.emit(_cursor)
	)
	
	back.button_up.connect(
		func () -> void:
			visible = false
	)

	var _map_btn: MapSelectButton = map_select_container.get_first_map()
	selected_map_changed(_map_btn)


func selected_map_changed(_btn: MapSelectButton) -> void:
	var _name: String = _btn.name
	var _scene: PackedScene = _btn.scene
	
	_cursor["map"] = {
		"name" : "",
		"scene" : null,
	}
	_cursor["map"]["name"] = _name
	_cursor["map"]["scene"] = _scene
	
	map_title_name.text = _name



	
