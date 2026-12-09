extends Node
class_name HealthState


signal healed()
signal damaged()
signal death()


var init_health: int
var _point: int


func get_unit() -> PathedUnit:
	return get_parent() as PathedUnit


func _enter_tree() -> void:
	init_health = get_unit().info.hp
	_point = init_health


func damage(value: int) -> void:
	if _point == 0: return
	
	_point = maxi(_point - value, 0)
	damaged.emit()
	if _point == 0:
		death.emit()


func heal(value: int) -> void:
	if _point == 0: return
	
	_point += value
	healed.emit()



	
