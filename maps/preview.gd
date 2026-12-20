extends Node3D

@onready var camera: Camera3D = $Camera3D

func _ready() -> void:
	camera.position = Vector3(-100, 24, 100)
	camera.current = true
	camera.make_current()
	camera.look_at(Vector3(-72, 2, 72), Vector3.UP)
	print("CRIME STATE map preview camera: ", camera.global_position)
