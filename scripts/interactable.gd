extends Area3D
class_name Interactable

# PROPERTIES

@export var radius: float = 1.0
@onready var marker = $Marker3D
@onready var collision = $CollisionShape3D

var parent: Node3D
var tween: Tween


# FUNCTIONS

func _ready() -> void:
	collision.shape = collision.shape.duplicate()
	
	var sphere := collision.shape as SphereShape3D
	sphere.radius = radius


func interact(person: CharacterBody3D) -> void:
	if parent:
		parent.interact(person)


func add_to_marker(node: Node3D, move_duration: float = 0.1) -> void:
	if tween:
		tween.kill()
	
	tween = create_tween()
	tween.tween_property(
		node,
		"global_position",
		marker.global_position,
		move_duration
	)
	
	await tween.finished
