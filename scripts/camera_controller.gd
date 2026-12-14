extends Node3D

# PROPERTIES

@onready var shake_rig = $ShakeRig
@onready var camera = $ShakeRig/Camera3D

var shake_offset: Vector3 = Vector3.ZERO
var shake_strength: float = 0
var shake_speed: float = 5


# FUNCTIONS

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	_update_shake(delta)


func _update_shake(delta: float):
	shake_strength = lerpf(shake_strength, 0.0, shake_speed * delta)
	
	shake_offset = Vector3(
		randf_range(-shake_strength, shake_strength),
		randf_range(-shake_strength * 0.5, shake_strength * 0.5),
		randf_range(-shake_strength, shake_strength)
	)
	
	shake_rig.position = shake_offset


func shake(strength: float, speed: float = 5):
	shake_speed = speed
	shake_strength = max(shake_strength, strength)
