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


# FUNCTIONS

func _ready() -> void:
	match type:
		Type.SALMON:
			salmon_node.show()
			tuna_node.hide()
			veggie_node.hide()
		Type.TUNA:
			salmon_node.hide()
			tuna_node.show()
			veggie_node.show()
		Type.VEGGIE:
			salmon_node.hide()
			tuna_node.hide()
			veggie_node.show()
