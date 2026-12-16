extends RigidBody3D
class_name Plate

# PROPERTIES

enum Location {
	TABLE, BELT, NONE
}

signal did_finish_eating(plate: Plate)

@onready var timer_hud = $TimerHud

var move_dir: float
var location: Location = Location.NONE

var belt_center: Vector3
var belt_radius: float
var belt_speed: float
var belt_angle: float

var eat_speed: float = 5.0
var eat_timer: float = 0.0


# FUNCTIONS

func _ready() -> void:
	timer_hud.setup_values()


func _process(delta: float) -> void:
	_eat_sushi(delta)
	timer_hud.position_bar(self)


func _physics_process(delta: float) -> void:
	_move_on_belt(delta)


func _eat_sushi(delta: float) -> void:
	if location != Location.TABLE:
		return
	
	eat_timer += delta
	timer_hud.update_time(eat_timer, eat_speed, true)
	
	if eat_timer >= eat_speed:
		did_finish_eating.emit(self)
		eat_timer = 0.0
		location = Location.BELT


func _move_on_belt(delta: float) -> void:
	if location != Location.BELT:
		return
	
	belt_angle += belt_speed * delta
	global_position.x = belt_center.x + cos(belt_angle) * belt_radius
	global_position.z = belt_center.z + sin(belt_angle) * belt_radius


# SIGNAL CALLBACK FUNCTIONS

func _on_belt_detector_body_entered(body: Node3D) -> void:
	if body.is_in_group("conveyor_belt"):
		var conveyor_belt = body as ConveyorBelt
		
		if conveyor_belt:
			location = Location.BELT
			belt_radius = conveyor_belt.belt_radius
			belt_speed = body.speed
