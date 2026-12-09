@tool
extends Line2D


const BLOOD_DECAL_IMAGE := preload("uid://c4a57uo2o6dkc")


func _init() -> void:
	texture_mode = Line2D.LINE_TEXTURE_STRETCH
	texture = BLOOD_DECAL_IMAGE


	
