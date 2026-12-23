extends Control
@onready var panel: Panel = $Panel
@onready var nameLabel: LineEdit = $Panel/Name
@onready var population: Label = $Population
@onready var stats_label: RichTextLabel = $Panel/Stats/StatsLabel

var selectedCreature


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	panel.hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _physics_process(delta: float) -> void:
	population.text = "Population: " + str(Global.population)



func creatureSelected(creature):
	selectedCreature = creature
	if not selectedCreature.stat_data.name == null:
		nameLabel.text = selectedCreature.stat_data.name
	else:
		nameLabel.text = nameLabel.placeholder_text
	panel.show()

#EXIT
func _on_button_pressed() -> void:
	panel.hide()


func _on_name_editing_toggled(toggled_on: bool) -> void:
	if not toggled_on:
		selectedCreature.stat_data.name = nameLabel.text
