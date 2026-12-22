extends Node2D

@onready var creaturesContainer = get_tree().current_scene.find_child("Creatures")

@export var creatures: int
@export var creature_scene: PackedScene


func _ready() -> void:
	for i in range(creatures):
		spawnCreature()
	
func spawnCreature():
	var creatureInstance = creature_scene.instantiate()
	creaturesContainer.add_child(creatureInstance)
	
