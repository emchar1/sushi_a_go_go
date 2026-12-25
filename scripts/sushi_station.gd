extends StaticBody3D
class_name SushiStation

# PROPERTIES

@onready var interactable1 = $Interactables/Interactable
@onready var interactable2 = $Interactables/Interactable2
@onready var interactable3 = $Interactables/Interactable3
@onready var interactable4 = $Interactables/Interactable4
@onready var interactable5 = $Interactables/Interactable5


# FUNCTIONS

func add_to_marker(node: Node3D, index: int) -> void:
	var interactable: Interactable
	
	match index:
		1: interactable = interactable1
		2: interactable = interactable2
		3: interactable = interactable3
		4: interactable = interactable4
		5: interactable = interactable5
	
	interactable.add_to_marker(node)


func interact(person: CharacterBody3D) -> void:
	pass
	#var player = person as Player
	#
	#if player:
		#var plate = player.carried_plate
		#
		#if plate:
			#plate.drop_off(player, Plate.Location.BELT)
			##plate.drop_off(player, Plate.Location.NONE)
			#add_to_marker(plate, 5)
