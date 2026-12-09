@icon("uid://ci5bo2lirlq64")
@tool
extends Area2D
class_name MapTrigger


signal unit_entered(_body: PathedUnit)


func _init() -> void:
	monitorable = false
	monitoring = true
	
	set_collision_mask_value(1, false)
	set_collision_layer_value(1, false)
	
	set_collision_mask_value(2, true)
	
	
	if !Engine.is_editor_hint():
		body_entered.connect(
			func(body: Node2D) -> void:
				if body is PathedUnit:
					unit_entered.emit(body)
					_triggered()
		)


# OVERRIDE
func _triggered() -> void:
	pass






	
