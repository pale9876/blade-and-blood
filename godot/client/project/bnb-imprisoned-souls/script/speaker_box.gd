extends Sprite2D
class_name SpeakerBox


@export var stream: AudioStream
@export var repeat: bool = false
@export var autoplay: bool = false

@onready var player: AudioStreamPlayer2D = $AudioStreamPlayer2D


func _ready() -> void:
	player.finished.connect(stream_finished)
	
	if autoplay:
		play(stream)


# OVERRIDE
func stream_finished() -> void:
	if repeat:
		play(stream)


func play(_stream: AudioStream) -> void:
	player.stream = _stream
	player.play()
