extends Node2D

@onready var creaturesContainer = get_tree().current_scene.find_child("Creatures")
@onready var map: TileMapLayer = $Map

@export var creature_scene: PackedScene


func _ready() -> void:
	Global.canvasLayer.get_child(1).show()
	Global.tileMap = map
	if not Global.continued:
		for i in range(Global.creatures):
			spawnCreature()
			Global.population += 1
	for i in range(5):
		await get_tree().physics_frame
	Global.canvasLayer.get_child(1).hide()
	
func spawnCreature():
	var creatureInstance = creature_scene.instantiate()
	creatureInstance.stat_data = CreatureStats.new()
	creatureInstance.stat_data.randomizeStats()
	creatureInstance.needsPosition = true
	creaturesContainer.add_child(creatureInstance)
	
