extends StaticBody3D
class_name SushiStation

# PROPERTIES

@onready var interactable1 = $Interactables/SushiStationInteractable
@onready var interactable2 = $Interactables/SushiStationInteractable2
@onready var interactable3 = $Interactables/SushiStationInteractable3
@onready var interactable4 = $Interactables/SushiStationInteractable4
@onready var interactable5 = $Interactables/SushiStationInteractable5


# FUNCTIONS

func add_to_marker(node: Node3D, index: int) -> void:
	var interactable: SushiStationInteractable
	
	match index:
		1: interactable = interactable1
		2: interactable = interactable2
		3: interactable = interactable3
		4: interactable = interactable4
		5: interactable = interactable5
	
	interactable.add_to_marker(node)
