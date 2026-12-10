@tool
extends Node2D
class_name Map


signal state_changed()

const TILE_SIZE: Vector2i = Vector2i(256, 256)


@export var state: GlobalClassified.MapState = GlobalClassified.MapState.SAFE:
	set(type):
		state = type


@export var color_variant: Dictionary[GlobalClassified.MapState, Color] = {
	GlobalClassified.MapState.SAFE : Color(0.766, 0.929, 0.97, 1.0),
	GlobalClassified.MapState.ALERT : Color(1.0, 0.744, 0.27, 1.0),
	GlobalClassified.MapState.DANGER : Color(1.0, 0.41, 0.41, 1.0),
	GlobalClassified.MapState.BATTLE : Color(1.0, 0.0, 0.017, 1.0),
	GlobalClassified.MapState.EVENT : Color(0.36, 0.296, 0.4, 1.0),
}


@export var region: Rect2i = Rect2i(Vector2i(0, 0), Vector2i(11, 2)):
	set(rect):
		region = rect
		queue_redraw()


@export_category("DEBUG")
@export var debug_color: Color = Color(0.0, 0.91, 0.878, 0.0):
	set(_color):
		debug_color = _color
		queue_redraw()
@export var draw_region: bool = false:
	set(toggle):
		draw_region = toggle
		queue_redraw()


@onready var spawned_projectile: Node2D = %SpawnedProjectile


func add_projectile(_node: Node2D) -> void:
	spawned_projectile.add_child.call_deferred(_node)


func is_current_stage() -> bool:
	return get_stage().is_player()


func _draw() -> void:
	if Engine.is_editor_hint(): return
	
	if draw_region:
		draw_rect(
			get_region_size(),
			debug_color, false, 3.
		)


func get_player_camera() -> PlayerCamera:
	return get_stage().get_node("PlayerCamera") as PlayerCamera


func get_debug_camera() -> DebugCamera:
	return get_node("DebugCamera") as DebugCamera


func get_region_size() -> Rect2:
	return Rect2(Vector2(), Vector2(TILE_SIZE) * Vector2(region.size))


func get_stage() -> Path2D:
	return get_node("%Stage")


func change_state(_state: int) -> void:
	state = _state as GlobalClassified.MapState
	state_changed.emit()


func get_state_color() -> Color:
	if color_variant.has(state):
		return color_variant[state]

	return Color.WHITE
