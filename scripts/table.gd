@tool
extends StaticBody3D
class_name Table

# PROPERTIES

@export var color: Color:
	set(value):
		color = value
		_set_table_color()

@onready var mesh = $MeshInstance3D
@onready var player_marker = $PlayerMarker3D
@onready var sushi_marker = $SushiMarker3D

var plate_position_orig: Vector3 = Vector3.ZERO
var has_plate: bool = false


# FUNCTIONS

func _ready() -> void:
	_set_table_color()


func _set_table_color() -> void:
	if not is_inside_tree():
		return
	
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	mesh.material_override = material


# SIGNAL CALLBACK FUNCTIONS

func _on_player_detector_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		print("Player detected!")


func _on_plate_detector_body_entered(body: Node3D) -> void:
	if body.is_in_group("plate"):
		if has_plate:
			return
		
		var plate = body as Plate
		
		if plate:
			if not plate.has_sushi:
				return
			
			if not plate.did_finish_eating.is_connected(_put_plate_back_on_belt):
				plate.did_finish_eating.connect(_put_plate_back_on_belt)
			
			has_plate = true
			plate.location = Plate.Location.TABLE
			plate_position_orig = plate.global_position
			
			var tween = create_tween()
			tween.tween_property(
				plate,
				"global_position",
				sushi_marker.global_position,
				0.25
			)


func _put_plate_back_on_belt(plate: Plate) -> void:
	plate.did_finish_eating.disconnect(_put_plate_back_on_belt)
	
	has_plate = false
	
	var tween = create_tween()
	tween.tween_property(
		plate,
		"global_position",
		plate_position_orig,
		0.25
	)
