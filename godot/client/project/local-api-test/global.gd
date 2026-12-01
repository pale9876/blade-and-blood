extends Node


const DATE_DATA_CONTAINER: PackedScene = preload("uid://bcb8xre65jej5")
const EMAIL_DATA_CONTAINER: PackedScene = preload("uid://bj5jwhuunj0iu")
const PASSWORD_DATA_CONTAINER: PackedScene = preload("uid://f0pqlc4swg26")
const STRING_DATA_CONTAINER: PackedScene = preload("uid://b02qawo8mikdm")
const IMAGE_DATA_CONTAINER: PackedScene = preload("uid://mhmx2wc2u8it")


const DATA_CONTAINER_DICT: Dictionary[String, PackedScene] = {
	"String" : STRING_DATA_CONTAINER,
	"Date" : DATE_DATA_CONTAINER,
	"Email" : EMAIL_DATA_CONTAINER,
	"Password" : PASSWORD_DATA_CONTAINER,
	"Image" : IMAGE_DATA_CONTAINER,
}


var err_panel: ErrorPanel
var image_importer: ImageImporter


var _log: Dictionary = {}
var _undoredo: UndoRedo


func _init() -> void:
	_undoredo = UndoRedo.new()

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_undo"):
		_undoredo.undo()

	elif event.is_action_pressed("ui_redo"):
		_undoredo.redo()


func set_undoredo(
	action_name: String,
	undo: Callable, redo: Callable,
	reference: Object
) -> void:
	_undoredo.create_action(action_name)
	_undoredo.add_do_method(redo)
	_undoredo.add_do_reference(reference)
	_undoredo.add_undo_method(undo)
	_undoredo.commit_action()


func alert_err(err_name: String, err_msg: String) -> void:
	err_panel.init_err_msg(err_name, err_msg)


func stamp_log(data: Dictionary) -> void:
	var time_stamp: String = Time.get_time_string_from_system()
	_log[time_stamp] = data


func save_log() -> bool:
	var file := FileAccess.open("user://save_logs.save", FileAccess.WRITE)
	var result := file.store_string(
		JSON.stringify(_log)
	)
	
	return result


func update_log() -> void:
	pass

	
