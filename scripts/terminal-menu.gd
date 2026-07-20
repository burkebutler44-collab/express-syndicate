extends Panel

signal mission_selected(scene_path: String)

@onready var close_button: Button = $MarginContainer/VBoxContainer/CloseButton
@onready var mission1: Button = $MarginContainer/VBoxContainer/Mission1Button
@onready var mission2: Button = $MarginContainer/VBoxContainer/Mission2Button

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS

	close_button.pressed.connect(_on_close_pressed)

	mission1.pressed.connect(func():
		emit_signal("mission_selected", "res://scenes/missions/Mission1.tscn")
	)

	mission2.pressed.connect(func():
		emit_signal("mission_selected", "res://scenes/missions/Mission1.tscn")
	)

func _on_close_pressed() -> void:
	_close_menu()

func _close_menu() -> void:
	visible = false
	scale = Vector2.ONE
	modulate.a = 1.0
	get_tree().paused = false
