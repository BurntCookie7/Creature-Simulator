extends Control
@onready var texture_rect: TextureRect = $Panel/TextureRect
@onready var texture_rect_3: TextureRect = $Panel/TextureRect3
@onready var continueButton: Button = $Panel/Continue


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	texture_rect.self_modulate = Color.from_hsv(randf(), 1.0, randf_range(0.5, 1.0))
	texture_rect_3.self_modulate = Color.from_hsv(randf(), 1.0, randf_range(0.5, 1.0))
	if FileAccess.file_exists(Global.save_path):
		continueButton.show()
	else:
		continueButton.hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_new_game_pressed() -> void:
	Global.continued = false
	get_tree().change_scene_to_file("res://UI/NewGameMenu.tscn")


func _on_continue_pressed() -> void:
	Global.load_game()
