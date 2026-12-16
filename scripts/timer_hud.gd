extends Node2D

# PROPERTIES

@export var bar_scale := 1.0

@onready var control_node = $Control
@onready var timer_bar = $Control/Bar
@onready var show_timer = $Timer

var timer_tween: Tween
var camera: Camera3D


# FUNCTIONS

func setup_values():
	camera = get_viewport().get_camera_3d()
	modulate.a = 0
	control_node.scale = Vector2(bar_scale, bar_scale)


func position_bar(node3D: Node3D):
	var offset := Vector3(-1.5 * bar_scale, 0, 2)
	var world_position := node3D.global_position + offset + Vector3.UP * 1.5
	position = camera.unproject_position(world_position)


func update_time(time: float, max_time: float, show_bar: bool = true) -> void:
	var ratio := (max_time - time) / max_time
	
	timer_bar.scale.x = ratio
	
	if show_bar:
		if timer_tween:
			timer_tween.kill()
		
		modulate.a = 1.0
		show_timer.start()


# SIGNAL CALLBACK FUNCTIONS

func _on_timer_timeout() -> void:
	if timer_tween:
		timer_tween.kill()
	
	timer_tween = create_tween()
	timer_tween.tween_property(
		self,
		"modulate:a",
		0.0,
		0.5
	)
