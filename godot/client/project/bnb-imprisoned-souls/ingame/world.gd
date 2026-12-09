@tool
extends Node2D
class_name World


const MAP_TILE: Vector2i = Vector2i(256, 256)


@export var world_size: Vector2i = Vector2i(80, 10)
var _coord: Dictionary[Vector2i, Map] = {}


@onready var debug_camera: DebugCamera = %DebugCamera


func push_map(_map: Map, _point: Vector2i) -> void:
	add_child(_map)


func remove_map(_point: Vector2i) -> void:
	var _map := _coord[_point]
	remove_child(_map)


func get_minimap() -> MinimapUI:
	return (get_parent() as Ingame).get_minimap()


	
