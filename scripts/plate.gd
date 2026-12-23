extends RigidBody3D
class_name Plate

# PROPERTIES

enum Location {
	TABLE, BELT, EXIT, PLAYER, NONE
}

signal did_finish_eating(plate: Plate)

@onready var sushi_node = $Sushi
@onready var timer_hud = $TimerHud

const SUSHI_GROUP_SCENE = preload("res://scenes/sushi_group.tscn")

var move_dir: float
var location: Location = Location.NONE

var belt_center: Vector3
var belt_radius: float = 8
var belt_speed: float = PI / 4
var belt_angle: float

var eat_speed: float = 5.0
var eat_timer: float = 0.0

var has_sushi: bool:
	get:
		var sushi_count: int = 0
		
		for node in sushi_node.get_children():
			if node is SushiGroup:
				sushi_count += 1
		
		return sushi_count > 0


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
		
		for node in sushi_node.get_children():
			node.queue_free()


func _move_on_belt(delta: float) -> void:
	if location != Location.BELT:
		return
	
	belt_angle += belt_speed * delta
	global_position.x = belt_center.x + cos(belt_angle) * belt_radius
	global_position.z = belt_center.z + sin(belt_angle) * belt_radius


func add_sushi(sushi_type: SushiGroup.Type) -> void:
	var sushi_group = SUSHI_GROUP_SCENE.instantiate()
	sushi_group.position.y = 0.5
	sushi_group.type = sushi_type
	
	sushi_node.add_child(sushi_group)


func interact(person: CharacterBody3D) -> void:
	print("Interact.Plate: ", person.name)


func carry(player: Player) -> void:
	player.carried_plate = self
	location = Location.PLAYER
	_turn_off_world_collision_mask()


func drop_off(player: Player, point: Node3D) -> void:
	player.carried_plate = null
	location = Location.NONE
	_turn_on_world_collision_mask()


func _turn_off_world_collision_mask() -> void:
	collision_mask = 0


func _turn_on_world_collision_mask() -> void:
	collision_mask = 1


# SIGNAL CALLBACK FUNCTIONS

func _on_belt_detector_body_entered(body: Node3D) -> void:
	if body.is_in_group("belt_entry_exit"):
		var entry_exit = body as BeltEntryExit
		
		if not entry_exit:
			return
		
		if entry_exit.type == BeltEntryExit.Type.ENTRY:
			location = Location.BELT
		elif entry_exit.type == BeltEntryExit.Type.EXIT:
			if has_sushi:
				return
			
			location = Location.EXIT
	elif body.is_in_group("conveyor_belt"):
		if location == Location.PLAYER:
			return
		
		var conveyor_belt = body as ConveyorBelt
		
		if conveyor_belt:
			location = Location.BELT
