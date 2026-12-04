extends Resource
class_name UnitMotionInformation


@export var name: StringName
@export var block_cancel: bool = false
@export var dodge_cancel: bool = false


@export_group("Animation")
@export var anim_library: AnimationLibrary
@export var library_name: StringName


@export_group("Player")
@export var action_input: PackedStringArray
@export var ev_name: StringName
