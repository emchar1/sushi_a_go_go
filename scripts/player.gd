extends CharacterBody3D
class_name Player

# PROPERTIES

@export var speed: float = 5.0
@export var rot_speed: float = 20.0
@export var sway_max: float = 0.2

var move_dir: Vector2
var switch_sway: bool = false


# FUNCTIONS

func _ready() -> void:
	pass


func _physics_process(delta: float) -> void:
	_read_input()
	_read_movement(delta)
	
	move_and_slide()


func _read_input() -> void:
	move_dir = Input.get_vector(
		"move_left",
		"move_right",
		"move_up",
		"move_down"
	)
	
	var confirm_dragged = (
		Input.is_action_pressed("action_confirm")
	)
	
	var confirm_pressed = (
		Input.is_action_just_released("action_confirm")
	)
	
	var cancel_pressed = (
		Input.is_action_just_released("action_cancel")
	)
	
	if confirm_dragged:
		print("dragging....")
	
	if confirm_pressed:
		print("Confirm pressed")
	
	if cancel_pressed:
		print("Cancel pressed")


func _read_movement(delta: float) -> void:
	# Player Rotation
	if move_dir:
		var target_rot = atan2(-move_dir.x, -move_dir.y)
		rotation.y = lerp_angle(rotation.y, target_rot, rot_speed * delta)
		rotation.z += delta * (-2.0 if switch_sway else 2.0)
		
		if rotation.z >= sway_max:
			switch_sway = true
		elif rotation.z <= -sway_max:
			switch_sway = false
	
	# Player Movement
	velocity.x = move_dir.x * speed
	velocity.z = move_dir.y * speed
