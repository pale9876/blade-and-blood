extends MarginContainer
class_name PlayerAchievementsManager


const ACHIEVEMENT_ATTR_CONTAINER: PackedScene = preload("uid://cgxnjdwigwfw")


@onready var achievement_ui_container: VBoxContainer = %AchievementUIContainer
@onready var description_popup: AchievementDescriptionPopup = %AchievementDescriptionPopup

@onready var close: Button = %Close
@onready var empty_alert: CenterContainer = $PanelContainer/Panel/EmptyAlert
@onready var check_completed_filter: CheckButton = %CheckCompletedFilter


func _ready() -> void:
	close.button_up.connect(
		func() -> void:
			hide()
	)
	
	empty_alert.visible = is_achieve_container_empty()


func save_achievement_as_state() -> Dictionary:
	return {}


func is_achieve_container_empty() -> bool:
	return achievement_ui_container.get_child_count() == 0


func add_achievement_to_list(attr_info: AchievementInformation) -> void:
	var _container := ACHIEVEMENT_ATTR_CONTAINER.instantiate() as AchievementAttr

	_container.achieve_info = attr_info
	_container.mouse_entered.connect(
		func() -> void:
			description_popup.description.text = _container.achieve_info.description
			description_popup.popup(
				Rect2i(_container.position, Vector2i(300, 200))
			)
	)
	
	_container.mouse_exited.connect(
		func() -> void:
			description_popup.hide()
	)
	
	achievement_ui_container.add_child(_container)
