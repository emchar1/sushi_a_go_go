extends StaticBody3D
class_name Table

# PROPERTIES

@export var color: Color

@onready var mesh = $MeshInstance3D
@onready var player_marker = $PlayerMarker3D
@onready var sushi_marker = $SushiMarker3D

var is_full: bool = false


# FUNCTIONS

func _ready() -> void:
	_set_table_color()


func _set_table_color() -> void:
	var material = StandardMaterial3D.new()
	material.albedo_color = color
	
	mesh.set_surface_override_material(0, material)


# SIGNAL CALLBACK FUNCTIONS

func _on_player_detector_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		print("Player detected!")


func _on_sushi_detector_body_entered(body: Node3D) -> void:
	if body.is_in_group("sushi"):
		if is_full:
			return
		
		var plate = body as Plate
		
		if plate:
			plate.is_on_belt = false
			plate.global_position = sushi_marker.global_position
			is_full = true
