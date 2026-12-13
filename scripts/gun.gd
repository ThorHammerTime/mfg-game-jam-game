extends Node2D

@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var marker_2d: Marker2D = $Marker2D

var time : int = 1

const BULLET = preload("uid://0pesrsetq3lf")
#var PLAYER_BULLET = preload("uid://0pesrsetq3lf")

var paused : bool = false

var is_machine_gun : bool = false

func _process(delta: float) -> void:
	
	if not paused:
		look_at(get_global_mouse_position())
		
		rotation_degrees = wrap(rotation_degrees, 0, 360)
		if rotation_degrees > 90 and rotation_degrees < 270:
			scale.y = -1
		else:
			scale.y = 1
		
		if is_machine_gun:
			if Input.is_action_pressed("fire"):
				var bullet_instance = BULLET.instantiate()
				get_tree().root.add_child(bullet_instance)
				bullet_instance.global_position = marker_2d.global_position
				bullet_instance.rotation = rotation
		else:
			if Input.is_action_just_pressed("fire"):
				var bullet_instance = BULLET.instantiate()
				get_tree().root.add_child(bullet_instance)
				bullet_instance.global_position = marker_2d.global_position
				bullet_instance.rotation = rotation

func add_time():
	
	marker_2d.position.x += 100
	
	print("gun add_time")
