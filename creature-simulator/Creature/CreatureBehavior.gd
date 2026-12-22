extends CharacterBody2D
@onready var sprite: Sprite2D = $Sprite2D
@onready var navigation: NavigationAgent2D = $NavigationAgent2D

@export var stat_data: CreatureStats

const SPEED = 100.0
const TURNSPEED = 600.0  # degrees per second (same as 10 per frame at 60 fps)

var heading := 0.
var spawned: bool = false
var navigationTime = 0.0
#var wanderRadius = 200.0

func _ready() -> void:
	sprite.self_modulate = Color.from_hsv(randf(), 1.0, randf_range(0.5, 1.0))

	var point := Vector2.ZERO
	while point == Vector2.ZERO:
		await get_tree().physics_frame
		point = getRandomPoint()

	global_position = point
	navigate()
	spawned = true
	stat_data = stat_data.duplicate()
	stat_data.randomizeStats()

func _physics_process(delta: float) -> void:
	if not spawned:
		return
	
	navigationTime -= delta
	if navigationTime <= 0.0 or navigation.is_navigation_finished():
		navigate()
		return

	var next = navigation.get_next_path_position()
	velocity = global_position.direction_to(next) * SPEED
	move_and_slide()
	
func getRandomPoint() -> Vector2:
	var map = navigation.get_navigation_map()
	return NavigationServer2D.map_get_random_point(map, navigation.navigation_layers, true)

func navigate():
	navigation.target_position = getReachablePoint()
	navigationTime = randf_range(1.0, stat_data.wanderDuration)

func getNearbyPoint() -> Vector2:
	var offset = Vector2.from_angle(randf() * TAU) * sqrt(randf()) * stat_data.wanderDistance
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
