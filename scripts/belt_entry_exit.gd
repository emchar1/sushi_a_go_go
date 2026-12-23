extends StaticBody3D
class_name BeltEntryExit

# PROPERTIES

enum Type {
	ENTRY, EXIT
}

@export var type: Type
@onready var plate_detector = $PlateDetector
@onready var marker = $Marker3D

var plates: Array[Plate] = []


# FUNCTIONS

func _ready() -> void:
	plate_detector.parent = self
	
	match type:
		Type.ENTRY:
			$CSGPolygon3D.material.albedo_color = Color("80ff00ff")
		Type.EXIT:
			$CSGPolygon3D.material.albedo_color = Color("ff0080ff")


func stack_plate(plate: Plate) -> void:
	var tween = create_tween()
	tween.tween_property(
		plate,
		"global_position",
		marker.global_position,
		0.25
	)
	
	plates.append(plate)
	print("BeltEntryExit.stack_plate() stack count: ", plates.size())


func get_plate() -> Plate:
	if plates.is_empty():
		print("Empty")
		return null
	
	var plate = plates.pop_front()
	
	print("BeltEntryExit.get_plate() stack count: ", plates.size())
	
	return plate


# SIGNAL CALLBACK FUNCTIONS

func _on_plate_detector_body_entered(body: Node3D) -> void:
	if body.is_in_group("plate"):
		var plate = body as Plate
		
		if not plate:
			return
		
		print("plate.location: ", plate.location)
		
		if plate.location == Plate.Location.PLAYER:
			return
		
		stack_plate(body)
