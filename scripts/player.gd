extends Person
class_name Player

# PROPERTIES

@onready var interaction_shape = $ShapeCast3D
@onready var carry_marker = $Marker3D

var carried_plate: Plate


# FUNCTIONS

func _ready() -> void:
	super._ready()
	
	# Counter-rotate ray to player's x-tilt so it's always level
	interaction_shape.global_rotation.x = 0.0
	name = "Player"


func _physics_process(delta: float) -> void:
	super._physics_process(delta)
	_read_input()
	
	velocity.y += get_gravity().y * delta
	
	if carried_plate:
		carried_plate.global_position = carry_marker.global_position


func _read_input() -> void:
	move_dir = Input.get_vector(
		"move_left",
		"move_right",
		"move_up",
		"move_down"
	)
	
	var action_pressed = Input.is_action_just_pressed("action_confirm")
	
	if action_pressed:
		interact()


func interact() -> void:
	if not interaction_shape.is_colliding():
		return
	
	for i in range(interaction_shape.get_collision_count()):
		var collider = interaction_shape.get_collider(i)
		
		if collider.has_method("interact"):
			collider.interact(self)
