extends Node2D

@onready var tileMap: TileMapLayer = $"../Map"


@export var heightNoise: FastNoiseLite
@export var noise_scale: float = 1.0
@export var water_height: float = -0.1
@export var sand_height: float = -0.05
@export var dirt_height: float = 0.1
@export var bush_scene: PackedScene

func generateSeed():
	if Global.mapSeed == null:
		heightNoise.seed = randi()
		Global.mapSeed = heightNoise.seed
	else:
		heightNoise.seed = Global.mapSeed
	
func generateMap():
	generateSeed()
	await get_tree().process_frame
	tileMap.clear()
	for x in range(Global.mapSize.x):
		for y in range(Global.mapSize.y):
			var n2D = heightNoise.get_noise_2d(x * noise_scale, y * noise_scale)
			if n2D < water_height:
				tileMap.set_cell(Vector2i(x, y), 0, Vector2i(1, 1))
			elif n2D < sand_height and n2D >= water_height:
				tileMap.set_cell(Vector2i(x, y), 0, Vector2i(1, 0))
			elif n2D < dirt_height and n2D >= sand_height:
				tileMap.set_cell(Vector2i(x, y), 0, Vector2i(0, 1))
			else:
				tileMap.set_cell(Vector2i(x, y), 0, Vector2i(0, 0))
				
func _ready() -> void:
	generateMap()
	while getRandomPoint() == Vector2.ZERO:
		await get_tree().physics_frame
	Global.mapGenerated = true
	if not Global.continued:
		Global.seed = heightNoise.seed
		spawnBushes(50)
	

func spawnBushes(amount: int):
	for i in range(amount):
		var bush_instance = bush_scene.instantiate()
		bush_instance.global_position = getRandomPoint()
		get_tree().root.add_child(bush_instance)

func getRandomPoint():
	var map = get_world_2d().navigation_map
	return NavigationServer2D.map_get_random_point(map, 1, true)
