extends LevelTemplate

@export var scroll_speed: float = 100.0
#@export var end_x: float = 8000.0

@export var player_scene: PackedScene
@onready var p1_spawn: Marker2D = $World/SpawnPoints/P1Spawn
@onready var p2_spawn: Marker2D = $World/SpawnPoints/P2Spawn

@onready var cam: Camera2D = $"CameraRig/Camera2D"

func _ready() -> void:
	var p1 := spawn_player(player_scene, get_spawn("P1Spawn"))
	PartySpawner.configure_player(
		p1, "Nexus", Color(0.2, 0.4, 1.0),
		"p1_left","p1_right","p1_up","p1_down","p1_interact"
	)

	var p2 := spawn_player(player_scene, get_spawn("P2Spawn"))
	PartySpawner.configure_player(
		p2, "Zero", Color(0.2, 1.0, 0.4),
		"p2_left","p2_right","p2_up","p2_down","p2_interact"
	)


func _physics_process(delta: float) -> void:
	cam.global_position.x += scroll_speed * delta

	# Optional: end by camera position (if you want)
	# if cam.global_position.x >= end_x:
	#     GameFlow.go_to_hub()

func _on_finish_line_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		GameFlow.go_to_hub()
