@tool
extends StaticBody3D
class_name BeltEntryExit

# PROPERTIES

enum Type {
	ENTRY, EXIT
}

@export var type: Type:
	set(value):
		type = value
		_set_color()


@onready var plate_interactable = $PlateInteractable

var plates: Array[Plate] = []


# FUNCTIONS

func _ready() -> void:
	plate_interactable.parent = self
	
	_set_color()


func _set_color() -> void:
	match type:
		Type.ENTRY:
			$CSGPolygon3D.material.albedo_color = Color("80ff00ff")
		Type.EXIT:
			$CSGPolygon3D.material.albedo_color = Color("ff0080ff")


func stack_plate(plate: Plate) -> void:
	plate_interactable.add_to_marker(plate)
	plates.append(plate)
	print("BeltEntryExit.stack_plate() stack count: ", plates.size())


func get_plate() -> Plate:
	if plates.is_empty():
		print("No plates stacked!!!")
		return null
	
	var plate = plates.pop_front()
	print("BeltEntryExit.get_plate() stack count: ", plates.size())
	return plate


func interact(person: CharacterBody3D) -> void:
	var player = person as Player
	
	if not player:
		return
	
	if type == BeltEntryExit.Type.ENTRY:
		var plate: Plate = player.carried_plate
		
		if plate:
			plate.drop_off(player, Plate.Location.BELT)
	elif type == BeltEntryExit.Type.EXIT:
		var plate: Plate
		
		if player.carried_plate:
			plate = player.carried_plate
			plate.drop_off(player, Plate.Location.EXIT)
			stack_plate(plate)
		else:
			plate = get_plate()
			
			if plate:
				plate.carry(player)


# SIGNAL CALLBACK FUNCTIONS

func _on_plate_interactable_body_entered(body: Node3D) -> void:
	if body.is_in_group("plate"):
		var plate = body as Plate
		
		if not plate:
			return
		
		if plate.location == Plate.Location.PLAYER:
			return
		
		#print("Stacking plate...")
		#stack_plate(body)


func _on_belt_interactable_body_entered(body: Node3D) -> void:
	if body.is_in_group("plate"):
		var plate = body as Plate
		
		if not plate:
			return
		
		if plate.location != Plate.Location.BELT:
			return
		
		if type == Type.EXIT:
			plate.location = Plate.Location.EXIT
			stack_plate(plate)
			#print("found a plate!")
