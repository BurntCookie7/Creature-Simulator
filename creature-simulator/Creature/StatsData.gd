class_name CreatureStats extends Resource


var SPEED: float = 100
var SightRange: float = 200.0
var wanderDuration: float = 30
var name: StringName
var hunger: float
var color: Color

func randomizeStats():
	color = Color.from_hsv(randf(), 1.0, randf_range(0.5, 1.0))
	SPEED = randf_range(10.0, 500.0)
	SightRange = randf_range(1.0, 1000.0)
	wanderDuration = randf_range(1.0, 60)
	
func setStatsAsChild(parent1, parent2):
	SPEED = (parent1.stat_data.SPEED + parent2.stat_data.SPEED) / 2.0
	SightRange = (parent1.stat_data.SightRange+ parent2.stat_data.SightRange) / 2.0
	wanderDuration = (parent1.stat_data.wanderDuration + parent2.stat_data.wanderDuration) / 2.0
	color = (parent1.stat_data.color + parent2.stat_data.color) / 2
	
func to_dict() -> Dictionary:
	return {
		"SPEED": SPEED,
		"SightRange": SightRange,
		"wanderDuration": wanderDuration,
		"name": name,
		"hunger": hunger,
		"color": color,
	}
	
func from_dict(data: Dictionary):
	SPEED = data.SPEED
	SightRange = data.SightRange
	wanderDuration = data.wanderDuration
	name = data.name
	hunger = data.hunger
	color = data.color
