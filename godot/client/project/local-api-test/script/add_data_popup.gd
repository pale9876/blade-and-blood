extends PopupPanel
class_name AddDataPopup


signal request_add_data(data_name: String, type: String)


@onready var push_data: Button = %PushData
@onready var data_type_option: DataTypeOption = %DataTypeOption
@onready var data_attr: VBoxContainer = %DataAttrContainer
@onready var data_name_edit: LineEdit = %DataNameEdit


func _init() -> void:
	visible = false


func _ready() -> void:
	push_data.button_up.connect(
		func() -> void:
			if data_name_edit.text.is_empty():
				return
			
			request_add_data.emit(
				data_name_edit.text,
				data_type_option.get_data_type()
			)
			
			_clear()
	)


func _clear() -> void:
	data_type_option.selected = 0
	data_name_edit.text = ""




	
