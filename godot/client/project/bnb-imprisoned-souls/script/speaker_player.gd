@tool
extends AudioStreamPlayer2D
class_name SpeakerSFXPlayer


const PLACEHOLDER_SONG: AudioStream = preload("uid://cpb5k4jupenut")


func _init() -> void:
	max_distance = 635.
	attenuation = .466
	bus = "SFX"
