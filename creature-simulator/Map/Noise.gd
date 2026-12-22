extends Node
@onready var sprite: Sprite2D = $"../Sprite2D"

@export var noise: FastNoiseLite
@export var noise_gradient: Gradient

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.mapTexture = sprite
	noise.seed = randi()
	var noiseColored = NoiseTexture2D.new()
	noiseColored.noise = noise
	noiseColored.color_ramp = noise_gradient
	sprite.texture = noiseColored
	noiseColored.width = Global.mapSize.x
	noiseColored.height = Global.mapSize.y
	#sprite.position = get_viewport().get_visible_rect().size / 2

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
