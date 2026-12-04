@tool
extends Node2D
class_name DirectionSpriteModuler


@export var right: Texture2D:
	set(_texture):
		right = _texture
		_right.texture = _texture


@export var left: Texture2D:
	set(_texture):
		left = _texture
		_left.texture = _texture


@export var flip_by_direction: bool = false:
	set(_toggle):
		flip_by_direction = _toggle
		_left.flip_h = _left.name == &"Left" if _toggle else false


var _left: Sprite2D
var _right: Sprite2D


@export var hframes: int = 1:
	set(val):
		hframes = maxi(1, val)
		propagate_hframes()

@export var vframes: int = 1:
	set(val):
		vframes = maxi(1, val)
		propagate_vframes()


@export_custom(PROPERTY_HINT_NONE, "", PROPERTY_USAGE_DEFAULT | PROPERTY_USAGE_KEYING_INCREMENTS)
var frame: int = 0:
	set(val):
		frame = clampi(val, 0, hframes * vframes - 1)
		if is_node_ready():
			get_current_sprite().frame = frame


@export_range(-1, 1, 2) var direction: int = 1:
	set(val):
		direction = clampi(val, -1, 1)
		_update()


@export var offset: Vector2 = Vector2(0., 0.):
	set(value):
		offset = value
		for node: Node in get_children():
			(node as Sprite2D).offset = offset


func _init() -> void:
	_left = Sprite2D.new()
	_left.name = &"Left"
	
	_right = Sprite2D.new()
	_right.name = &"Right"
	
	add_child(_left)
	add_child(_right)


func _ready() -> void:
	_update()


func propagate_hframes() -> void:
	_left.hframes = hframes
	_right.hframes = hframes


func propagate_vframes() -> void:
	_left.vframes = vframes
	_right.vframes = vframes


func _update() -> void:
	if !is_inside_tree(): return
	
	var current_sprite: Sprite2D = get_current_sprite()
	current_sprite.frame = frame
	
	for node: Node in get_children():
		if node is Sprite2D:
			var sprite := node as Sprite2D
			sprite.visible = current_sprite == node
			
			


func _import_texture(tex: Texture) -> void:
	for node: Node in get_children():
		if node is Sprite2D:
			if node.visible:
				node.texture = tex


func get_current_sprite() -> Sprite2D:
	return get_node(_get_dir_strpath()) as Sprite2D


func _get_dir_strpath() -> NodePath:
	match direction:
		-1:
			return ^"Left"
		1:
			return ^"Right"
	return ^""
