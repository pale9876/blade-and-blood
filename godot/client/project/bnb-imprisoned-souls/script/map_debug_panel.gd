extends CanvasLayer
class_name MapDebugPanel


@onready var state_debug_options: MapStateDebugPanel = %StateDebugOptions

@onready var debug_camera_speed: Label = %CameraSpeed
@onready var debug_camera_zoom: Label = %CameraZoom


func _init() -> void:
	visible = false


func _enter_tree() -> void:
	Global.debug_toggled.connect(
		func (_toggle: bool) -> void:
			#if !get_map().is_player(): return
			if !Global.player.is_inside_tree(): return
			
			visible = _toggle
			
			var player_camera := Global.player_camera
			var debug_camera := get_debug_camera()
			
			if _toggle:
				debug_camera.global_position = player_camera.global_position
				debug_camera.make_current()
			else:
				player_camera.make_current()
	)


func get_debug_camera() -> DebugCamera:
	return (get_parent() as Ingame).get_world().debug_camera


	
