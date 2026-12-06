@tool
extends TextureRect
class_name ValueCountBox


@export var color: Color = Color.WHITE:
	set(_color):
		color = _color
		if texture:
			(texture as GradientTexture2D).gradient.colors = [color, outline]
@export var outline: Color = Color("00ffff"):
	set(_color):
		outline = _color
		if texture:
			(texture as GradientTexture2D).gradient.colors = [color, outline]


func _init() -> void:
	var _gradient_t := GradientTexture2D.new()
	var _gradient := Gradient.new()
	
	_gradient.colors = [color, outline]
	_gradient.offsets = [.0, .825]
	_gradient.interpolation_mode = Gradient.GRADIENT_INTERPOLATE_CONSTANT
	
	_gradient_t.fill = GradientTexture2D.FILL_SQUARE
	_gradient_t.fill_from = Vector2(.5, .5)
	_gradient_t.fill_to = Vector2(1., 0.)
	
	_gradient_t.gradient = _gradient
	texture = _gradient_t

	expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	stretch_mode = TextureRect.STRETCH_KEEP_ASPECT
