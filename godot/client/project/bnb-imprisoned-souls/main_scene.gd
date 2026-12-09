extends Node


signal blink()


# Import
const Ingame: Script = preload("uid://lf1g8r7wbov3")
const Option: Script = preload("uid://b6wu325meysae")
const Title: Script = preload("uid://dtu3imugbu0pm")
const Hud: Script = preload("uid://dgntyiu05self")
const DialogUI: Script = preload("uid://borjea45xky04")


# Scenes
#const START_MAP: PackedScene = preload("uid://ccd41t1qrjttn")

@onready var ingame: Ingame = %Ingame
@onready var title: Title = %Title
#@onready var anim: AnimationPlayer = $AnimationPlayer


var _tresv: TReservation


func _ready() -> void:
	ingame.process_mode = Node.PROCESS_MODE_DISABLED
	
	ingame.hide()
	#hud.hide()
	
	Global.game_started.connect(on_start)
	
	title.show()


func on_start(_game_info: Dictionary) -> void:
	title.hide()
	
	ingame.show()

	ingame.process_mode = Node.PROCESS_MODE_INHERIT
	
	var _scene := _game_info["map"]["scene"] as PackedScene
	var _map := _scene.instantiate() as Map
	
	ingame.get_world().push_map(_map, Vector2i())


func transition(from: Control, to: Control) -> void:
	if _tresv:
		return
	
	_tresv = TReservation.new(from, to)
	
	await blink
	
	_tresv.from.visible = false
	_tresv.to.visible = true
	_tresv = null


func exec_transition() -> void:
	blink.emit()


func get_world() -> World:
	return ingame.get_world()


func get_background() -> CanvasLayer:
	return get_node(^"%Background")


func get_foreground() -> CanvasLayer:
	return get_node(^"%Foreground")


func get_filter_layer() -> CanvasLayer:
	return get_node(^"FilterLayer")



func get_anim() -> AnimationPlayer:
	return get_node(^"AnimationPlayer")


class TReservation:
	var from: Control
	var to: Control

	func _init(_from: Control, _to: Control) -> void:
		from = _from
		to = _to
	
