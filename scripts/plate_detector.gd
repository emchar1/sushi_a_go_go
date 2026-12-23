extends Area3D
class_name PlateDetector

# PROPERTIES

var parent: BeltEntryExit


# FUNCTIONS

func interact(person: CharacterBody3D) -> void:
	var player = person as Player
	
	if not player or not parent:
		return
	
	var plate = parent.get_plate()
	
	if plate:
		plate.carry(player)
