extends MethodTab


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


@onready var data_attr: VBoxContainer = %DataAttrContainer
@onready var add_data: Button = %AddData
@onready var remove: Button = %Remove


@onready var add_data_popup: AddDataPopup = $PostContainer/AddDataPopup
@onready var data_remove_popup_ui: PopupPanel = $PostContainer/DataRemovePopupUI
@onready var clear_datas: Button = %ClearDatas


var _undoredo: UndoRedo


func _init() -> void:
	_undoredo = UndoRedo.new()


func _clear() -> void:
	if data_attr.get_child_count() > 0:
		for attr: Node in data_attr.get_children():
			attr.queue_free()


func _ready() -> void:
	add_data.button_up.connect(
		func() -> void:
			add_data_popup.popup()
	)
	
	add_data_popup.request_add_data.connect(
		func(data_name: String, type: String) -> void:
			var _container: DataContainer = DATA_CONTAINER_DICT[type].instantiate()
			_container.set_data_name(data_name)
			
			Global.set_undoredo(
				"Data Added",
				data_attr.remove_child.bind(_container),
				data_attr.add_child.bind(_container),
				_container
			)

			add_data_popup.hide()
	)
	
	remove.button_up.connect(
		func() -> void:
			data_remove_popup_ui.popup()
	)
	
	clear_datas.button_up.connect(
		func() -> void:
			_clear()
	)
