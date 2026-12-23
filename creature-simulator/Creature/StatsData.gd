class_name CreatureStats extends Resource


var SPEED: float = 100
var wanderDistance: float = 200.0
var wanderDuration: float = 30
var name: StringName

func randomizeStats():
	SPEED = randf_range(10.0, 500.0)
	wanderDistance = randf_range(1.0, 1000)
	wanderDuration = randf_range(1.0, 60)
	
