extends Person
class_name Player

# PROPERTIES

@onready var interactable = $Interactable

var carried_plate: Plate


# FUNCTIONS

func _ready() -> void:
	super._ready()
	
	# Counter-rotate ray to player's x-tilt so it's always level
	interactable.global_rotation.x = -22.0
	interactable.parent = self


func _physics_process(delta: float) -> void:
	super._physics_process(delta)
	_read_input()
	
	velocity.y += get_gravity().y * delta
	
	if carried_plate:
		interactable.add_to_marker(carried_plate)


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
	for body in interactable.get_overlapping_bodies():
		if body.has_method("interact"):
			body.interact(self)
	
	for area in interactable.get_overlapping_areas():
		if area.has_method("interact"):
			area.interact(self)
