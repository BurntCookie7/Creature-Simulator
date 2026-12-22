extends Node2D

@onready var tileMap: TileMapLayer = $"../Map"


@export var heightNoise: FastNoiseLite
@export var noise_scale: float = 1.0
@export var water_height: float = -0.1
@export var sand_height: float = -0.05
@export var dirt_height: float = 0.0

func generateSeed():
	heightNoise.seed = randi()
	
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
	await get_tree().physics_frame
	await get_tree().physics_frame
	Global.mapGenerated = true
