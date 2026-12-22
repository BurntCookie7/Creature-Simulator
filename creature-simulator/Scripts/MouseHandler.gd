extends Node2D

var image

# Called when the node enters the scene tree for the first time.
#func _ready() -> void:
#	while image == null:
#		await get_tree().process_frame
#		image = Global.mapTexture.texture.get_image()
#	print(image)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	pass
	#if image == null:
	#	#print(image)
	#	return
	#var map = Global.mapTexture
	#var local = map.get_local_mouse_position()
	#var pixel: Vector2i
	#
	#if map is Sprite2D:
	#	pixel = Vector2i((local - map.get_rect().position).floor())
	#elif map is TextureRect:
	#	pixel = Vector2i((local / map.size * Vector2(image.get_size())).floor())
	#
	#if Rect2i(Vector2i.ZERO, image.get_size()).has_point(pixel):
	#	var color = image.get_pixelv(pixel)
	#	#print(color)
		
func getColor(position: Vector2):
	if image == null:
		#print(image)
		return
	var map = Global.mapTexture
	var pixel: Vector2i
	
	if map is Sprite2D:
		pixel = Vector2i((position - map.get_rect().position).floor())
	elif map is TextureRect:
		pixel = Vector2i((position / map.size * Vector2(image.get_size())).floor())
	
	if Rect2i(Vector2i.ZERO, image.get_size()).has_point(pixel):
		var color = image.get_pixelv(pixel)
		#print(color)
