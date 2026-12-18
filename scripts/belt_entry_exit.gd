extends StaticBody3D
class_name BeltEntryExit

# PROPERTIES

enum Type {
	ENTRY, EXIT
}

@export var type: Type
@onready var marker = $Marker3D

var stack_count: int = 0


# FUNCTIONS

func stack_plate(plate: Plate) -> void:
	var tween = create_tween()
	tween.tween_property(
		plate,
		"global_position",
		marker.global_position,
		0.25
	)
	
	stack_count += 1
