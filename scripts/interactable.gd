extends Area3D
class_name Interactable

# PROPERTIES

@onready var marker = $Marker3D

var parent: Node3D


# FUNCTIONS

func interact(person: CharacterBody3D) -> void:
	if parent:
		parent.interact(person)


func add_to_marker(node: Node3D) -> void:
	node.global_position = marker.global_position
