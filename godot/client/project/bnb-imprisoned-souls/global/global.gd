extends Node



# Scene



# Save Path
const DEFAULT_SAVE_PATH: String = "res://savedata/autosave.res"


const DEFAULT_ENV: Dictionary = {
	"path" : "user://savedata/test_datas/"
}


# Import
const MainScene: Script = preload("uid://cplgj2iixr7f6")
const Hud: Script = preload("uid://dgntyiu05self")
const Ingame: Script = preload("uid://lf1g8r7wbov3")


signal title_entered()

signal debug_toggled()
signal save_complete()
signal game_started(game_info: Dictionary)


var player: Player
var player_camera: PlayerCamera
var current_data_name: String
var ingame_setting_ui: Control

var debug_mode: bool = false


func _init() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	player_camera = PlayerCamera.new()
	player_camera.name = &"PlayerCamera"


func _enter_tree() -> void:
	get_tree().set_auto_accept_quit(false)


func _notification(what: int) -> void:
	match what:
		NOTIFICATION_WM_CLOSE_REQUEST:
			#save_data()
			get_tree().quit()


func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("toggle_debug"):
		debug_mode = !debug_mode
		debug_toggled.emit(debug_mode)


func save_data(_path: String, _data: Dictionary) -> GlobalClassified.Result:
	var _result: GlobalClassified.Result = Data.save_data(_path, _data)
	
	if _result == GlobalClassified.Result.SUCCESS:
		save_complete.emit()

	return _result


class Data extends RefCounted:
	static func load_data(_path: String) -> Dictionary:
		if !FileAccess.file_exists(_path):
			return {}
		
		var _file := FileAccess.open(_path, FileAccess.READ)
		var _line := _file.get_line()
		var _json := JSON.new()
		
		var err := _json.parse(_line)
		if err != OK:
			printerr("%s << Data Load Error => JSON PARSED FAILED" % _path)
			return {}
		
		_file.close()

		return _json.data
	
	
	static func save_data(_path: String, _data: Dictionary) -> GlobalClassified.Result:
		if _path.is_empty():
			return GlobalClassified.Result.FAILED
		
		var _file := FileAccess.open(_path, FileAccess.READ)
		var json_string: String = JSON.stringify(_data)
		_file.store_line(json_string)
		
		return GlobalClassified.Result.SUCCESS


	
