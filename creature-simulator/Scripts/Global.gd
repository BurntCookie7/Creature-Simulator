extends Node

var mapTexture: Sprite2D
var mapSize: Vector2 = Vector2(150, 100)
var mapGenerated: bool
var canvasLayer: CanvasLayer
var tileMap: TileMapLayer
var population: int = 0
var mapSeed = null
var seed: int
var creatures: int = 100
var save_path = "user://SaveData.cfg"
var creatureScene = preload("res://Creature/Creature.tscn")
var bushScene = preload("res://Bush/Bush.tscn")
var continued: bool = false
#@onready var creatureContainer = get_tree().current_scene.find_child("Creatures")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if FileAccess.file_exists("user://SaveData.cfg"):
		pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func wait(frames: int):
	for i in range(frames):
		await get_tree().physics_frame

func _physics_process(delta: float) -> void:
	pass

func reset():
	pass
	
func save_game():
	var data = {"seed": mapSeed, "size": mapSize, "creatures": [], "bushes": []}
	for c in get_tree().get_nodes_in_group("Creature"):
		data.creatures.append({"pos": c.global_position, "stats": c.stat_data.to_dict()})
	for b in get_tree().get_nodes_in_group("Bush"):
		data.bushes.append({"pos": b.global_position})
	var file = FileAccess.open(save_path, FileAccess.WRITE)
	file.store_var(data)
	

func save_value(section, key, variant):
	var config = ConfigFile.new()
	config.load(save_path)
	config.set_value(section, key, variant)
	config.save(save_path)
	
func load_game():
	if not FileAccess.file_exists(save_path):
		return
	var file = FileAccess.open(save_path, FileAccess.READ)
	var data = file.get_var()
	mapSeed = data.seed
	mapSize = data.get("size", mapSize)
	continued = true
	get_tree().change_scene_to_file("res://Root.tscn")
	await get_tree().scene_changed
	var root = get_tree().current_scene
	var creatureContainer = root.find_child("Creatures")
	for entry in data.creatures:
		var c = creatureScene.instantiate()
		c.stat_data = CreatureStats.new()
		c.stat_data.from_dict(entry.stats)
		creatureContainer.add_child(c)
		c.global_position = entry.pos
	for entry in data.bushes:
		var b = bushScene.instantiate()
		get_tree().root.add_child(b)
		b.global_position = entry.pos
