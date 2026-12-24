extends Node

var mapTexture: Sprite2D
var mapSize: Vector2 = Vector2(150, 100)
var mapGenerated: bool
var canvasLayer: CanvasLayer
var tileMap: TileMapLayer
var population: int = 0
var seed: int
var creatures: int = 100
var save_path = "user://SaveData.cfg"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if FileAccess.file_exists("user://SaveData.cfg"):
		pass
	else:
		var config_file = ConfigFile.new()
		config_file.save(save_path)
		save_game()
	load_game()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func wait(frames: int):
	for i in range(frames):
		await get_tree().physics_frame

func _physics_process(delta: float) -> void:
	pass

func restart():
	pass
	
func save_game():
	var save_nodes = get_tree().get_nodes_in_group("Persist")
	for node in save_nodes:
		if node is Node2D and node.is_in_group("Creature"):
			save_value("CreaturePos", str(node.name), node.global_position)
			save_value("CreatureStats", str(node.name), node.stat_data)
	

func save_value(section, key, variant):
	var config = ConfigFile.new()
	config.load(save_path)
	config.set_value(section, key, variant)
	config.save(save_path)
	
func load_game():
	var config = ConfigFile.new()
	if config.load(save_path) != OK:
		return #no save
