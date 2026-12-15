extends StaticBody3D

# PROPERTIES

@export var speed: float = PI / 4
@onready var belt_nodes = $BeltNodes

var belts: Array[Node] = []


# FUNCTIONS

func _ready() -> void:
	belts = belt_nodes.get_children()
	
	for i in range(belts.size()):
		var belt = belts[i] as MeshInstance3D
		belt.material_override = belt.get_active_material(0).duplicate()
		
		var material = belt.material_override
		var tween = create_tween()
		
		tween.set_loops()
		tween.tween_property(
			material,
			"albedo_color",
			Color.MAGENTA if i % 2 == 0 else Color.CYAN,
			2.0
		)
		tween.tween_property(
			material,
			"albedo_color",
			Color.CYAN if i % 2 == 0 else Color.MAGENTA,
			2.0
		)


func _process(delta: float) -> void:
	rotation.y -= speed * delta
