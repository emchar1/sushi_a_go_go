extends StaticBody3D
class_name BeltEntryExit

# PROPERTIES

enum Type {
	ENTRY, EXIT
}

@export var type: Type
@onready var marker = $Marker3D
@onready var csg_polygon = $CSGPolygon3D

var plates: Array[Plate] = []


# FUNCTIONS

func _ready() -> void:
	match type:
		Type.ENTRY:
			csg_polygon.material.albedo_color = Color("80ff00ff")
		Type.EXIT:
			csg_polygon.material.albedo_color = Color("ff0080ff")


func stack_plate(plate: Plate) -> void:
	var tween = create_tween()
	tween.tween_property(
		plate,
		"global_position",
		marker.global_position,
		0.25
	)
	
	plates.append(plate)


func get_plate() -> Plate:
	if plates.is_empty():
		return null
	
	return plates.pop_front()
