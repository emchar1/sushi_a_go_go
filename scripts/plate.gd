extends RigidBody3D
class_name Plate

# PROPERTIES

var move_dir: float

var belt_center: Vector3
var belt_radius: float
var belt_speed: float
var belt_angle: float

var is_on_belt: bool = false


# FUNCTIONS

func _physics_process(delta: float) -> void:
	move_on_belt(delta)


func move_on_belt(delta: float) -> void:
	if not is_on_belt:
		return
	
	belt_angle += belt_speed * delta
	global_position.x = belt_center.x + cos(belt_angle) * belt_radius
	global_position.z = belt_center.z + sin(belt_angle) * belt_radius


func _on_belt_detector_body_entered(body: Node3D) -> void:
	if body.is_in_group("conveyor_belt"):
		var conveyor_belt = body as ConveyorBelt
		
		if conveyor_belt:
			is_on_belt = true
			belt_radius = conveyor_belt.belt_radius
			belt_speed = body.speed
