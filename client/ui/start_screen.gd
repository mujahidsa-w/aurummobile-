extends CanvasLayer

signal deploy_pressed

func _ready() -> void:
	layer = 30
	_build()
	visible = false

func open_screen() -> void:
	visible = true
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func close_screen() -> void:
	visible = false

func _build() -> void:
	var root := Control.new()
	root.name = "Root"
	root.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(root)

	var backdrop := TextureRect.new()
	backdrop.texture = load("res://assets/crime_state_backdrop.svg")
	backdrop.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	backdrop.stretch_mode = TextureRect.STRETCH_SCALE
	backdrop.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	backdrop.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.add_child(backdrop)

	var shade := ColorRect.new()
	shade.color = Color(0.015, 0.025, 0.04, 0.24)
	shade.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	shade.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.add_child(shade)

	var top_line := ColorRect.new()
	top_line.color = Color("#ed5938")
	top_line.anchor_right = 1.0
	top_line.offset_bottom = 4.0
	top_line.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.add_child(top_line)

	var center := CenterContainer.new()
	center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	root.add_child(center)

	var stack := VBoxContainer.new()
	stack.alignment = BoxContainer.ALIGNMENT_CENTER
	stack.add_theme_constant_override("separation", 12)
	stack.custom_minimum_size = Vector2(480, 0)
	center.add_child(stack)

	var mark := TextureRect.new()
	mark.texture = load("res://assets/crime_state_mark.svg")
	mark.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	mark.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	mark.custom_minimum_size = Vector2(88, 88)
	mark.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	mark.mouse_filter = Control.MOUSE_FILTER_IGNORE
	stack.add_child(mark)

	var title := _label("CRIME STATE", 62, Color("#f4f6f8"))
	stack.add_child(title)

	var accent := ColorRect.new()
	accent.color = Color("#ed5938")
	accent.custom_minimum_size = Vector2(74, 3)
	accent.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	stack.add_child(accent)

	var tagline := _label("SURVIVE  /  ADAPT  /  DOMINATE", 15, Color("#c2ccd7"))
	stack.add_child(tagline)

	var deploy := Button.new()
	deploy.text = "DEPLOY"
	deploy.custom_minimum_size = Vector2(240, 56)
	deploy.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	deploy.add_theme_font_size_override("font_size", 19)
	deploy.add_theme_color_override("font_color", Color.WHITE)
	var normal := StyleBoxFlat.new()
	normal.bg_color = Color("#e65332")
	normal.corner_radius_top_left = 7
	normal.corner_radius_top_right = 7
	normal.corner_radius_bottom_left = 7
	normal.corner_radius_bottom_right = 7
	deploy.add_theme_stylebox_override("normal", normal)
	var hover := normal.duplicate() as StyleBoxFlat
	hover.bg_color = Color("#ff704d")
	deploy.add_theme_stylebox_override("hover", hover)
	var pressed := normal.duplicate() as StyleBoxFlat
	pressed.bg_color = Color("#b83d27")
	deploy.add_theme_stylebox_override("pressed", pressed)
	deploy.pressed.connect(func() -> void: deploy_pressed.emit())
	stack.add_child(deploy)

	var hint := _label("TACTICAL SURVIVAL  ·  BATTLE ROYALE", 12, Color("#91a0b2"))
	stack.add_child(hint)

	var credit := _label("A GAME BY MUJAHID", 13, Color("#e5eaf0"))
	credit.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_WIDE)
	credit.position.y = -42
	credit.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	credit.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.add_child(credit)

func _label(value: String, font_size: int, tint: Color) -> Label:
	var label := Label.new()
	label.text = value
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.add_theme_font_size_override("font_size", font_size)
	label.add_theme_color_override("font_color", tint)
	return label
