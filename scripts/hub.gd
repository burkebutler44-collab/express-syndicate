extends Node2D

@export var player_scene: PackedScene
@export var p1_spawn_path: NodePath
@export var p2_spawn_path: NodePath
@onready var terminal_menu := $UI/TerminalMenu

func _ready() -> void:
	var p1_spawn := get_node(p1_spawn_path) as Marker2D
	var p2_spawn := get_node(p2_spawn_path) as Marker2D

	var p1 := player_scene.instantiate()
	add_child(p1)
	p1.global_position = p1_spawn.global_position
	p1.left_action = "p1_left"
	p1.right_action = "p1_right"
	p1.up_action = "p1_up"
	p1.down_action = "p1_down"
	p1.interact_action = "p1_interact"
	p1.name = "Nexus"
	_set_player_color(p1, Color(0.2, 0.4, 1.0)) # blue

	var p2 := player_scene.instantiate()
	add_child(p2)
	p2.global_position = p2_spawn.global_position
	p2.left_action = "p2_left"
	p2.right_action = "p2_right"
	p2.up_action = "p2_up"
	p2.down_action = "p2_down"
	p2.interact_action = "p2_interact"
	p2.name = "Zero"
	_set_player_color(p2, Color(0.2, 1.0, 0.4)) # green
	
	terminal_menu.mission_selected.connect(_on_mission_selected)

func _set_player_color(player: Node, color: Color) -> void:
	var body_rect := player.get_node("BodyPoly") as Polygon2D
	body_rect.color = color
	
func _on_mission_selected(scene_path: String) -> void:
	terminal_menu.visible = false
	get_tree().paused = false
	get_tree().change_scene_to_file(scene_path)
