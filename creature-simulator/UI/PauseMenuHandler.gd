extends Control



func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ESC"):
		get_tree().paused = not get_tree().paused
		visible = get_tree().paused

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_return_pressed() -> void:
	get_tree().paused = not get_tree().paused
	visible = get_tree().paused


func _on_quit_pressed() -> void:
	get_tree().quit()


func _on_save_pressed() -> void:
	Global.save_game()


func _on_main_menu_pressed() -> void:
	get_tree().change_scene_to_file("res://Title Screen/TitleScreen.tscn")
