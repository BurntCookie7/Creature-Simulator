extends StaticBody2D
@onready var berry_spawns: Node2D = $BerrySpawns

@export var berry_sprite: Texture
@onready var berryPositions: Array = berry_spawns.get_children()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	setupBerries()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func setupBerries():
	for child in berryPositions:
		var sprite: Sprite2D = child.get_child(0)
		sprite.texture = berry_sprite
