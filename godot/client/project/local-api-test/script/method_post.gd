extends MethodTab


@onready var data_attr: VBoxContainer = %DataAttrContainer
@onready var add_data: Button = %AddData
@onready var remove: Button = %Remove


@onready var add_data_popup: AddDataPopup = $PostContainer/AddDataPopup
@onready var data_remove_popup_ui: PopupPanel = $PostContainer/DataRemovePopupUI
@onready var clear_datas: Button = %ClearDatas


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
			var _container: DataContainer = Global.DATA_CONTAINER_DICT[type].instantiate()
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
