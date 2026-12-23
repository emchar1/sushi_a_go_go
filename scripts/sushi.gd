extends RigidBody3D
class_name Sushi

# PROPERTIES

enum Type { 
	SALMON, TUNA, VEGGIE
}

@export var type: Type

@onready var salmon_node = $Salmon
@onready var tuna_node = $Tuna
@onready var veggie_node = $Veggie
@onready var rice = $Rice
@onready var nori = $Nori
@onready var collision = $CollisionShape3D


# FUNCTIONS

func _ready() -> void:
	var node_scale: Vector3 = Vector3.ONE
	
	match type:
		Type.SALMON:
			salmon_node.show()
			tuna_node.hide()
			veggie_node.hide()
		Type.TUNA:
			salmon_node.hide()
			tuna_node.show()
			veggie_node.hide()
		Type.VEGGIE:
			salmon_node.hide()
			tuna_node.hide()
			veggie_node.show()
			
			node_scale = Vector3(0.5, 0.5, 0.5)
	
	salmon_node.scale = node_scale
	tuna_node.scale = node_scale
	veggie_node.scale = node_scale
	rice.scale = node_scale
	nori.scale = node_scale
	collision.scale = node_scale


func interact(person: CharacterBody3D) -> void:
	var type_str: String
	
	match type:
		Type.SALMON:
			type_str = "Salmon"
		Type.TUNA:
			type_str = "Tuna"
		Type.VEGGIE:
			type_str = "Veggie"
	
	print("Interact.Sushi(", type_str, "): ", person.name)
