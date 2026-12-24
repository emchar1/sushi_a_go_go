extends Area3D
class_name PlateDetector

# PROPERTIES

var parent: BeltEntryExit


# FUNCTIONS

func interact(person: CharacterBody3D) -> void:
	var player = person as Player
	
	if not player or not parent:
		return
	
	if parent.type == BeltEntryExit.Type.ENTRY:
		pass
	elif parent.type == BeltEntryExit.Type.EXIT:
		var plate: Plate
		
		if player.carried_plate:
			plate = player.carried_plate
			plate.drop_off(player)
			parent.stack_plate(plate)
		else:
			plate = parent.get_plate()
			
			if plate:
				plate.carry(player)
