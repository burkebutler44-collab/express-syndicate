extends Node2D

@export var prompt_path: NodePath
@export var area_path: NodePath
@export var menu_path: NodePath  # points to your UI menu node (we'll make it next)

var _players_in_range: Array[Node] = []

func _ready() -> void:
	var area := get_node(area_path) as Area2D
	area.body_entered.connect(_on_body_entered)
	area.body_exited.connect(_on_body_exited)

	# Hide prompt and menu at start
	var prompt := get_node(prompt_path) as Label
	prompt.visible = false

	var menu := get_node(menu_path) as CanvasItem
	menu.visible = false

func _process(_delta: float) -> void:
	# Show prompt if any player is close
	var prompt := get_node(prompt_path) as Label
	prompt.visible = _players_in_range.size() > 0

	# If a menu is open, don't allow re-opening
	var menu := get_node(menu_path) as CanvasItem
	if menu.visible:
		return

	# Check if any player pressed their interact button
	for p in _players_in_range:
		if p == null:
			continue

		if Input.is_action_just_pressed(p.interact_action):
			_open_menu()
			break

func _on_body_entered(body: Node) -> void:
	if body is CharacterBody2D:
		_players_in_range.append(body)

func _on_body_exited(body: Node) -> void:
	_players_in_range.erase(body)

func _open_menu() -> void:
	var menu := get_node(menu_path) as CanvasItem

	# Make it visible and reset visual state
	menu.visible = true
	menu.scale = Vector2(0.85, 0.85)
	menu.modulate.a = 0.0

	# Ensure menu keeps processing
	(menu as Node).process_mode = Node.PROCESS_MODE_ALWAYS

	# Animate in
	var tween := create_tween()
	tween.tween_property(menu, "scale", Vector2.ONE, 0.15)
	tween.parallel().tween_property(menu, "modulate:a", 1.0, 0.15)

	# Pause AFTER the animation finishes
	tween.finished.connect(func():
		get_tree().paused = true
	)
