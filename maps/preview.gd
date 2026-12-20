extends Node3D

@onready var camera: Camera3D = $Camera3D

func _ready() -> void:
	_hide_map_labels($VerdantReach)
	camera.position = Vector3(-87, 12, 88)
	camera.current = true
	camera.make_current()
	camera.look_at(Vector3(-72, 2, 72), Vector3.UP)
	await get_tree().process_frame
	print("CRIME STATE map preview camera: ", camera.global_position)

func _hide_map_labels(node: Node) -> void:
	if node is Label3D:
		node.visible = false
	for child in node.get_children():
		_hide_map_labels(child)
