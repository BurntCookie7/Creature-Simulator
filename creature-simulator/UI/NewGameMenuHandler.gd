extends Control
@onready var seedLine: LineEdit = $Panel/TextureRect/MapSeed/LineEdit


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_spin_box_value_changed(value: float) -> void:
	Global.creatures = value


func _on_load_map_pressed() -> void:
	get_tree().change_scene_to_file("res://Root.tscn")


func _on_line_edit_text_submitted(new_text: String) -> void:
	if new_text.is_valid_int():
		Global.mapSeed = new_text.to_int()
	else:
		Global.mapSeed = null


func _on_line_edit_text_changed(new_text: String) -> void:
	if new_text.is_valid_int():
		Global.mapSeed = new_text.to_int()
	else:
		Global.mapSeed = null


func _on_x_val_value_changed(value: float) -> void:
	Global.mapSize.x = value


func _on_y_val_value_changed(value: float) -> void:
	Global.mapSize.y = value
