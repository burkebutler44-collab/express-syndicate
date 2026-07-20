extends CharacterBody2D

@export var speed: float = 240.0
@export var jump_velocity: float = -420.0

# Input mapping names 
@export var left_action := "p1_left"
@export var right_action := "p1_right"
@export var up_action := "p1_up"
@export var down_action := "p1_down"

@export var interact_action := "p1_interact"

#@export var behind_camera_kill_distance := 500.0
@export var min_camera_leash := -500.0

func _physics_process(delta: float) -> void:

	var dirX := 0.0
	if Input.is_action_pressed(left_action):
		dirX -= 1.0
	if Input.is_action_pressed(right_action):
		dirX += 1.0
		
	var dirY := 0.0
	if Input.is_action_pressed(up_action):
		dirY -= 1.0
	if Input.is_action_pressed(down_action):
		dirY += 1.0

	velocity.x = dirX * speed
	velocity.y = dirY * speed
	
	# this is for killing the user if they fall to far backwards
	#var cam := get_viewport().get_camera_2d()
	#if cam and global_position.x < cam.global_position.x - behind_camera_kill_distance:
		#get_tree().reload_current_scene()

			
	move_and_slide()
