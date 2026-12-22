extends Camera2D

@onready var map: Node2D = $"../Map"

@onready var tileMap: TileMapLayer = map.get_child(1)

const ZOOMSTEP = 1.1
const MAXZOOM = 8.0

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and Input.is_mouse_button_pressed(MOUSE_BUTTON_MIDDLE):
		position -= event.relative / zoom
		clampCamera()
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_WHEEL_DOWN):
		zoomAtMouse(1.0 / ZOOMSTEP)
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_WHEEL_UP):
		zoomAtMouse(ZOOMSTEP)


func zoomAtMouse(factor: float):
	var before = get_global_mouse_position()
	zoom *= factor
	clampZoom()
	force_update_scroll()
	position += before - get_global_mouse_position()
	clampCamera()

func getMapRect() -> Rect2:
	var size = Vector2(Global.mapSize) * Vector2(tileMap.tile_set.tile_size)
	return tileMap.global_transform * Rect2(Vector2.ZERO, size)
	
func clampZoom():
	var fit = get_viewport_rect().size / getMapRect().size
	var minZoom = max(fit.x, fit.y)
	zoom = Vector2.ONE * clamp(zoom.x, minZoom, max(minZoom, MAXZOOM))

func clampCamera():
	clampZoom()
	var mapRect = getMapRect()
	var half = get_viewport_rect().size / zoom / 2.0
	position.x = clamp(position.x, mapRect.position.x + half.x, max(mapRect.position.x + half.x, mapRect.end.x - half.x))
	position.y = clamp(position.y, mapRect.position.y + half.y, max(mapRect.position.y + half.y, mapRect.end.y - half.y))
	force_update_scroll()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
