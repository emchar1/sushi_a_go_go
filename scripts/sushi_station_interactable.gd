extends Area3D
class_name SushiStationInteractable

# PROPERTIES

@onready var marker = $Marker3D


# FUNCTIONS

func add_to_marker(node: Node3D) -> void:
	node.global_position = marker.global_position
