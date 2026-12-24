extends Control
@onready var texture_rect: TextureRect = $Panel/TextureRect


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	texture_rect.self_modulate = Color.from_hsv(randf(), 1.0, randf_range(0.5, 1.0))


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_new_game_pressed() -> void:
	get_tree().change_scene_to_file("res://UI/NewGameMenu.tscn")
