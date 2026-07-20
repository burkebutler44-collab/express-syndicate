extends Node

const HUB_SCENE: PackedScene = preload("res://scenes/hub/Hub.tscn")

func go_to_hub() -> void:
	if HUB_SCENE:
		get_tree().change_scene_to_packed(HUB_SCENE)

func start_mission(index: int) -> void:
	get_tree().paused = false
	GameFlow.start_mission(index)
