extends Node3D

# PROPERTIES

@onready var camera = $CameraController
@onready var player = $Player
@onready var plate = $Plate


# FUNCTIONS

func _ready() -> void:
	plate.add_sushi(SushiGroup.Type.VEGGIE)
	pass
