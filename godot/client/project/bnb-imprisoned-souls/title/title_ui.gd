extends Control


# Import
const TitleUiButton: Script = preload("uid://chmqpyka2hi81")
const ClassList: Script = preload("uid://cdgr4w6hpl2ud")
const CharacterList: Script = preload("uid://dq6jdkets46eg")
const RadioButtonContainer: Script = preload("uid://dgxb13iyu7nlx")
#const GateScreen: Script = preload("uid://bpje5fqosbd7a")


@onready var ingame_option_ui: Control = %IngameOptionUI
@onready var title_screen: TextureRect = %TitleScreen
@onready var player_achievements: PlayerAchievementsManager = %PlayerAchievements
@onready var achievements: SoundButton = %Achievements
@onready var class_settings_ui: ClassSettingsUI = %ClassSettingsUI
@onready var option_page_container: TitleOptionPageContainer = %OptionPageContainer
@onready var enter_game: SoundButton = %EnterGame
@onready var before_game_start: PanelContainer = %BeforeGameStart


func _ready() -> void:
	ingame_option_ui.visible = false
	
	title_ui().show()
	
	get_achievements().hide()
	get_chara_settings().hide()
	class_settings_ui.hide()
	option_page_container.show()
	
	class_settings_ui.visibility_changed.connect(
		func() -> void:
			if !class_settings_ui.visible:
				option_page_container.visible = true
				option_page_container.index = 1
				pass
	)
	
	achievements.button_up.connect(
		func() -> void:
			player_achievements.show()
	)
	
	enter_game.button_up.connect(
		func() -> void:
			before_game_start.visible = true
			#Global.game_started.emit(null)
	)
	
	get_map_editor_btn().button_up.connect(
		func() -> void:
			pass
	)
	
	get_ingame_option_btn().button_up.connect(
		func() -> void:
			ingame_option_ui.visible = true
			
	)

	get_class_btn().button_up.connect(
		func() -> void:
			get_class_settings().show()
			option_page_container.visible = false
	)

	get_chara_radio_containers().toggled.connect(
		func() -> void:
			pass
	)
	
	title_screen.show()
	get_main_ui().show()


func _gui_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		pass


# Get (UI)
func get_chara_list() -> CharacterList:
	return get_node(^"%CharacterList") as CharacterList


func get_chara_radio_containers() -> RadioButtonContainer:
	return get_chara_list().get_radio_btn_container()


func get_main_ui() -> Control:
	return get_node(^"%MainUI") as Control


func get_achievements() -> Control:
	return get_node(^"%PlayerAchievements") as Control


func get_chara_settings() -> Control:
	return get_node(^"%CharacterSettings") as Control


func get_class_list() -> ClassList:
	return get_node(^"%ClassList") as ClassList


func get_ingame_option_btn() -> Button:
	return get_node(^"%Option") as Button


func get_profile_btn() -> Button:
	return get_node(^"%Profile") as Button


func get_achievement_btn() -> Button:
	return get_node(^"%Achievement") as Button


func get_map_editor_btn() -> Button:
	return get_node(^"%MapEditor") as Button


func get_class_btn() -> Button:
	return get_node(^"%Class") as Button


func get_class_settings() -> Control:
	return get_node(^"%ClassSettingsUI") as Control


func title_ui() -> Control:
	return get_node(^"%TitleUI") as Control

	
	
