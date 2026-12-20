extends Node3D

const Characters := preload("res://shared/characters.gd")
const SOLDIER_CT: PackedScene = preload("res://assets/characters/quaternius/soldier_ct.glb")
const SOLDIER_T: PackedScene = preload("res://assets/characters/quaternius/soldier_t.glb")

var appearance: Dictionary = {}
var first_person := false
var animation_state := "idle"
var _root: Node3D
var _animation_player: AnimationPlayer
var _weapon_nodes: Dictionary = {}
var _weapon_index := 0

func _ready() -> void:
	if appearance.is_empty():
		appearance = Characters.default_appearance(0)
	_rebuild()

func set_animation(state: String) -> void:
	animation_state = state
	_play_animation()

func apply_appearance(value: Dictionary) -> void:
	var safe := Characters.sanitize(value)
	if appearance == safe:
		return
	appearance = safe
	if is_inside_tree():
		_rebuild()

func set_first_person(value: bool) -> void:
	first_person = value
	if _root != null:
		_root.visible = not first_person

func set_weapon_visual(index: int) -> void:
	_weapon_index = clampi(index, 0, 2)
	_update_weapon_visibility()

func get_appearance() -> Dictionary:
	return appearance.duplicate(true)

func _rebuild() -> void:
	if _root != null and is_instance_valid(_root):
		remove_child(_root)
		_root.queue_free()
	_root = null
	_animation_player = null
	_weapon_nodes.clear()
	var safe := Characters.sanitize(appearance)
	appearance = safe
	var character_index := int(safe["character"])
	var model_scene: PackedScene = SOLDIER_CT if character_index % 2 == 0 else SOLDIER_T
	_root = model_scene.instantiate() as Node3D
	if _root == null:
		push_error("CRIME STATE operator model could not be instantiated.")
		return
	_root.name = "OperatorRig"
	_root.scale = Vector3.ONE * 0.35
	_root.visible = not first_person
	add_child(_root)
	_animation_player = _root.find_child("AnimationPlayer", true, false) as AnimationPlayer
	for weapon_name in ["AK", "Pistol", "SMG", "Sniper"]:
		var weapon_node := _root.find_child(weapon_name, true, false)
		if weapon_node != null:
			_weapon_nodes[weapon_name] = weapon_node
	_apply_palette(safe)
	_update_weapon_visibility()
	_play_animation()

func _apply_palette(value: Dictionary) -> void:
	var primary: Color = value["primary"]
	var secondary: Color = value["secondary"]
	var accent: Color = value["accent"]
	for node in _root.find_children("*", "MeshInstance3D", true, false):
		var mesh_instance := node as MeshInstance3D
		if mesh_instance.mesh == null:
			continue
		for surface_index in range(mesh_instance.mesh.get_surface_count()):
			var source_material := mesh_instance.get_active_material(surface_index)
			if not source_material is StandardMaterial3D:
				continue
			var material := (source_material as StandardMaterial3D).duplicate() as StandardMaterial3D
			var material_name := String(source_material.resource_name).to_lower()
			if material_name.contains("character_main"):
				material.albedo_color = primary
			elif material_name.contains("pants"):
				material.albedo_color = secondary
			elif material_name.contains("darkgrey"):
				material.albedo_color = secondary.darkened(0.32)
			elif material_name.contains("grey2"):
				material.albedo_color = accent.darkened(0.18)
			mesh_instance.set_surface_override_material(surface_index, material)

func _update_weapon_visibility() -> void:
	for weapon_node in _weapon_nodes.values():
		weapon_node.visible = false
	var selected: String = ["AK", "SMG", "Sniper"][_weapon_index]
	if _weapon_nodes.has(selected):
		_weapon_nodes[selected].visible = true

func _play_animation() -> void:
	if _animation_player == null:
		return
	var clip := "Idle"
	match animation_state:
		"walk":
			clip = "Walk"
		"run":
			clip = "Run_Gun"
		"crouch":
			clip = "Duck"
		"reload":
			clip = "Idle_Shoot"
		"dead":
			clip = "Death"
		"hit":
			clip = "HitReact"
		"jump":
			clip = "Jump"
		_:
			clip = "Idle"
	var selected_animation: StringName = &""
	for animation_name in _animation_player.get_animation_list():
		var candidate := String(animation_name)
		if candidate == clip or candidate.ends_with("|" + clip) or candidate.ends_with("/" + clip):
			selected_animation = animation_name
			break
	if selected_animation != &"":
		_animation_player.play(selected_animation, 0.15)
