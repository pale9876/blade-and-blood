extends UnitState


@export var blade_module: BladeModuleInfo


func _exit() -> void:
	super()
	create_cooldown(blade_module.쿨다운)
	get_unit().motion.x = 0.


	
