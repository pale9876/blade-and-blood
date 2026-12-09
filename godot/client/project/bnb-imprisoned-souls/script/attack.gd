extends UnitState
class_name BladeModulableState


@export var blade_module: BladeModuleInfo


func _exit() -> void:
	super()
	
	var _unit := get_unit()
	
	create_cooldown(blade_module.쿨다운)
	
	_unit.motion.x = 0.
	_unit.hitbox_component.clear()

	
