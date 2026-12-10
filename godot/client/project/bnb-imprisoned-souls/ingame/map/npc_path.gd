# npc_path.gd
extends Path2D
class_name NPCPath


const UNIT_TEMPLETE_SCENE: PackedScene = preload("uid://b44an1hsqtp23")


func add_unit(info: UnitInformation, progress: float = 0.) -> void:
	var npc: PathedUnit = UNIT_TEMPLETE_SCENE.instantiate()
	npc.info = info
	add_child(npc)
	npc.progress = progress
