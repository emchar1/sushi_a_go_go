extends Person
class_name Player

# PROPERTIES

@onready var carry_marker = $Marker3D

var plate_within_range: bool = false
var carried_plate: Plate


# FUNCTIONS

func _physics_process(delta: float) -> void:
	super._physics_process(delta)
	_read_input()
	
	if carried_plate:
		carried_plate.global_position = carry_marker.global_position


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
		#print("Dragging...")
		pass
	
	if confirm_pressed:
		print("Confirm pressed")
	
	if cancel_pressed:
		print("Cancel pressed")


func get_mouse_collision() -> Dictionary:
	# Get camera and mouse
	var camera := get_viewport().get_camera_3d()
	var mouse_pos := get_viewport().get_mouse_position()
	
	# Get positioning
	var origin := camera.project_ray_origin(mouse_pos)
	var direction := camera.project_ray_normal(mouse_pos)
	var end := origin + direction * 1000.0
	
	# Get raycast
	var query := PhysicsRayQueryParameters3D.create(origin, end)
	
	return get_world_3d().direct_space_state.intersect_ray(query)


# SIGNAL CALLBACK FUNCTIONS

func _on_sushi_detector_body_entered(body: Node3D) -> void:
	if body.is_in_group("plate"):
		var plate = body as Plate
		
		if plate:
			plate_within_range = true


func _on_sushi_detector_body_exited(body: Node3D) -> void:
	if body.is_in_group("plate"):
		var plate = body as Plate
		
		if plate:
			plate_within_range = false
