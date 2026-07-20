extends Node2D
class_name LevelTemplate

@onready var entities: Node = $Entities
@onready var spawn_points: Node = $World/SpawnPoints

func get_spawn(name: String) -> Marker2D:
	return spawn_points.get_node(name) as Marker2D

func spawn_player(packed: PackedScene, spawn: Marker2D) -> Node2D:
	var p := packed.instantiate() as Node2D
	p.global_position = spawn.global_position
	entities.add_child(p)
	return p
