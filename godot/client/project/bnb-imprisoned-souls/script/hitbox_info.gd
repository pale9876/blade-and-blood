@icon("uid://cph5y7calh2m")
@tool
extends Resource
class_name HitboxInformation


enum Type {
	KNOCKBACK,
	AERIAL,
	PUSHBACK,
	BLOWUP,
	POUND,
	DOWN_ATTACK,
}


const KNOCKBACK := Type.KNOCKBACK
const AERIAL := Type.AERIAL
const PUSHBACK := Type.PUSHBACK
const BLOWUP := Type.BLOWUP
const POUND := Type.POUND
const DOWN_ATTACK := Type.DOWN_ATTACK


@export var damage_base: int = 10
@export var state: Dictionary[StringName, BladeModuleStat] = {
	&"Idle" : BladeModuleStat.new(),
	#&"Down" : BladeModuleStat.new(),
	&"Aerial" : BladeModuleStat.new(),
}


	
