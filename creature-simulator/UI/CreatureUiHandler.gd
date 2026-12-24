extends Control
@onready var panel: Panel = $Panel
@onready var nameLabel: LineEdit = $Panel/Name
@onready var population: Label = $Population
@onready var stats_label: RichTextLabel = $Panel/Stats/StatsLabel
@onready var world_seed: Label = $Panel/WorldSeed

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
	stats_label.clear()
	selectedCreature = creature
	if not selectedCreature.stat_data.name == null:
		nameLabel.text = selectedCreature.stat_data.name
	else:
		nameLabel.text = nameLabel.placeholder_text
	panel.show()
	stats_label.append_text("Color: " + "#" + str(selectedCreature.stat_data.color.to_html()) + "\n")
	stats_label.append_text("Speed: " + str(round(selectedCreature.stat_data.SPEED)) + "\n")
	stats_label.append_text("Sight: " + str(round(selectedCreature.stat_data.SightRange)) + "\n")
	stats_label.append_text("Wander Duration: " + str(round(selectedCreature.stat_data.wanderDuration)) + "\n")
	world_seed.text = "World Seed: " + str(Global.mapSeed)

#EXIT
func _on_button_pressed() -> void:
	panel.hide()


func _on_name_editing_toggled(toggled_on: bool) -> void:
	if not toggled_on:
		selectedCreature.stat_data.name = nameLabel.text
