extends Node2D

@onready var creaturesContainer = get_tree().current_scene.find_child("Creatures")
@onready var map: TileMapLayer = $Map

@export var creatures: int
@export var creature_scene: PackedScene


func _ready() -> void:
	Global.tileMap = map
	for i in range(creatures):
		spawnCreature()
		Global.population += 1
	
func spawnCreature():
	var creatureInstance = creature_scene.instantiate()
	creaturesContainer.add_child(creatureInstance)
	
