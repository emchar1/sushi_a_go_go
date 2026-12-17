extends RigidBody3D
class_name SushiGroup

# PROPERTIES

enum Type { 
	SALMON, TUNA, VEGGIE
}

@onready var salmon_group = $Salmon
@onready var tuna_group = $Tuna
@onready var veggie_group = $Veggie

@export var type: Type


# FUNCTIONS

func _ready() -> void:
	match type:
		Type.SALMON:
			salmon_group.show()
			tuna_group.hide()
			veggie_group.hide()
		Type.TUNA:
			salmon_group.hide()
			tuna_group.show()
			veggie_group.hide()
		Type.VEGGIE:
			salmon_group.hide()
			tuna_group.hide()
			veggie_group.show()
