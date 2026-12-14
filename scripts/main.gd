extends Node3D

# PROPERTIES

@onready var camera = $CameraController
@onready var player = $Player

var shake_timer_interval: float = 2.0
var shake_timer: float = 0.0


# FUNCTIONS

func _ready() -> void:
	player.did_bump_into_wall.connect(_player_bumped_into_wall)
	pass


func _player_bumped_into_wall() -> void:
	camera.shake(0.2, 8)
	pass
