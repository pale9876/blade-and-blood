@tool
extends Node2D


const FIELD_NUMBER: Texture2D = preload("uid://8as1uvva7mj7")
const FIELD_SIGN: Texture2D = preload("uid://b7f0fr7w054kh")


var _number : Sprite2D
var _sign: Sprite2D


func _init() -> void:
	_sign = Sprite2D.new()
	_sign.texture = FIELD_SIGN
	_sign.hframes = 22
	_sign.vframes = 4
	add_child(_sign)
	
	_number = Sprite2D.new()
	_number.texture = FIELD_NUMBER
	_number.hframes = 22
	_number.vframes = 4
	add_child(_number)


func _ready() -> void:
	pass
