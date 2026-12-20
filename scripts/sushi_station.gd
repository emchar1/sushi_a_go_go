extends StaticBody3D
class_name SushiStation

# PROPERTIES

@onready var marker1 = $Markers/Marker3D
@onready var marker2 = $Markers/Marker3D2
@onready var marker3 = $Markers/Marker3D3
@onready var marker4 = $Markers/Marker3D4
@onready var marker5 = $Markers/Marker3D5


# FUNCTIONS

func add_to_marker(node: Node3D, index: int) -> void:
	var marker: Marker3D
	
	match index:
		1: marker = marker1
		2: marker = marker2
		3: marker = marker3
		4: marker = marker4
		5: marker = marker5
	
	node.global_position = marker.global_position
