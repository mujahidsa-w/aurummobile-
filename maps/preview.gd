extends Node3D

@onready var camera: Camera3D = $Camera3D

func _ready() -> void:
	camera.look_at(Vector3.ZERO, Vector3.UP)
