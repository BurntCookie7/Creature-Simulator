extends CharacterBody2D
@onready var sprite: Sprite2D = $Sprite2D
@onready var navigation: NavigationAgent2D = $NavigationAgent2D
@onready var nameTag: Label = $Sprite2D/NameTag
@onready var collision: CollisionShape2D = $CollisionShape2D
# @onready var movementTween = get_tree().create_tween()

var stat_data: CreatureStats

const SPEED = 100.0
const TURNSPEED = 600.0  # degrees per second (same as 10 per frame at 60 fps)
enum States{WANDERING, HUNGRY, FREAKY}
var state: States = States.WANDERING
var heading := 0.
var spawned: bool = false
var navigationTime = 0.0
var dragging: bool
var defaultScale = scale
var inWater: bool = false
var gender: int
var needsPosition: bool = false

#var wanderRadius = 200.0

func _input_event(viewport, event, shape_idx):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		dragging = true
		scale *= 1.2
	elif event is InputEventMouseButton and not event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		dragging = false
		scale = defaultScale
		navigationTime = 0.0
	if event is InputEventMouseButton and not event.pressed and event.button_index == MOUSE_BUTTON_RIGHT:
		Global.canvasLayer.find_child("CreatureUI").creatureSelected(self)

func _exit_tree() -> void:
	Global.population -= 1

func _ready() -> void:
	if stat_data == null: # fallback for creatures spawned elsewhere
		stat_data = CreatureStats.new()
		stat_data.randomizeStats()
	sprite.self_modulate = stat_data.color

	var point := Vector2.ZERO
	while point == Vector2.ZERO:
		await get_tree().physics_frame
		point = getRandomPoint()
	
	if needsPosition:
		global_position = point
	
	navigate()
	spawned = true

#func _draw() -> void:
#	if not dragging:
#		return
#	if stat_data == null:
#		return
#	var radius = stat_data.SightRange / global_scale.x  # stays accurate when picked up
#	draw_circle(Vector2.ZERO, radius, Color(stat_data.color, 0.3))  # faint fill
#	draw_arc(Vector2.ZERO, radius, 0.0, TAU, 64, Color(stat_data.color, 0.6), 2.0)  # outline

func _physics_process(delta: float) -> void:
	nameTag.text = stat_data.name
	queue_redraw()
	if spawned:
		getCurrentTile()
		waterHandler()
		stateHandler(delta)
	
	move_and_slide()
	
func getRandomPoint() -> Vector2:
	var map = navigation.get_navigation_map()
	return NavigationServer2D.map_get_random_point(map, navigation.navigation_layers, true)

func navigate():
	navigation.target_position = getReachablePoint()
	navigationTime = randf_range(1.0, stat_data.wanderDuration)

func getNearbyPoint() -> Vector2:
	var offset = Vector2.from_angle(randf() * TAU) * sqrt(randf()) * stat_data.SightRange
	var map = navigation.get_navigation_map()
	return NavigationServer2D.map_get_closest_point(map, global_position + offset)
	
func getReachablePoint() -> Vector2:
	var map = navigation.get_navigation_map()
	
	for attempt in 10:
		var target = getNearbyPoint()
		var path = NavigationServer2D.map_get_path(map, global_position, target, true)
		if not path.is_empty() and path[-1].distance_to(target) < 2.0:
			return target
	return global_position

func select():
	pass

func getCurrentTile():
	if not dragging:
		var local_pos = Global.tileMap.to_local(global_position)
		var currentTile = Global.tileMap.local_to_map(local_pos)
		if not currentTile == null:
			var tile_data = Global.tileMap.get_cell_tile_data(currentTile)
			if not tile_data == null:
				if tile_data.get_custom_data("isWater"):
					inWater = true
					return
				else:
					inWater = false
					return
		inWater = false
		
func waterHandler():
	if inWater:
		queue_free()
		
func stateHandler(delta):
	var next: States
	match state:
		States.WANDERING:
			if not dragging:
				if not spawned:
					return
				
				navigationTime -= delta
				if navigationTime <= 0.0:
					navigate()
					return

				if navigation.is_navigation_finished():
					velocity = Vector2.ZERO
					navigationTime = min(navigationTime, 1.0)  # pause up to 1s, then pick a new spot
					return

				var nextPosition = navigation.get_next_path_position()
				velocity = global_position.direction_to(nextPosition) * SPEED
				
			else:
				global_position = get_global_mouse_position()
