extends Sprite2D
class_name SpeakerBox


@onready var player: AudioStreamPlayer2D = $AudioStreamPlayer2D


func play(_stream: AudioStream) -> void:
	player.stream = _stream
	player.play()
