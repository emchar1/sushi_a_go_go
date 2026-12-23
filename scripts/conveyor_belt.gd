extends StaticBody3D
class_name ConveyorBelt

# PROPERTIES

@export var speed: float = PI / 4
@export var belt_radius: float = 8.0


# FUNCTIONS

func _ready() -> void:
	pass


func interact(person: CharacterBody3D) -> void:
	print("Interact.Conveyor Belt: ", person.name)
