extends StaticBody3D
class_name ConveyorBelt

# PROPERTIES

@export var speed: float = PI / 8

@onready var conveyor_belt_mesh = $MeshInstance3D
@onready var belt_nodes = $BeltNodes

var belts: Array[Node] = []
var belt_radius: float:
	get:
		return conveyor_belt_mesh.scale.x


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
	belt_nodes.rotation.y -= speed * delta
