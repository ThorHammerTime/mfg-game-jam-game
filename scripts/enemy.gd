extends Node2D

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

@onready var animation_player: AnimationPlayer = $AnimationPlayer

@export var health := 3
@export var damage_amount := 1

@export var is_reg_enemy : bool = true
@export var is_2nd : bool = false

var speed = 160

var paused : bool = false
var is_alive : bool = true

const PLAYER = preload("uid://bg4jkjedqauj6")


func die():
	paused = true
	sprite.visible = false
	is_alive = false

func damage():
	animation_player.play("damage")

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		if is_alive:
			body.health -= damage_amount
			body.damage()

func _ready():
	#bullet stuff
	var step = 2 * PI / spawn_point_count
	
	for i in range(spawn_point_count):
		var spawn_point = Node2D.new()
		var pos = Vector2(radius, 0).rotated(step * i)
		spawn_point.position = pos
		spawn_point.rotation = pos.angle()
		rotater.add_child(spawn_point)
		
	shoot_timer.wait_time = shoot_timer_wait_time
	shoot_timer.start()
	
	position.x = randf_range(-1240.0, 1240.0)
	position.y = randf_range(-952.0, 952.0)

func pause():
	paused = true

func unpause():
	if is_alive:
		paused = false

#Bullet Stuff
const BULLET = preload("uid://cuqaf7fv0f5df")

@onready var shoot_timer: Timer = $Shoot_Timer
@onready var rotater: Sprite2D = $Rotater


@export var rotate_speed = 100
@export var shoot_timer_wait_time = 0.3
@export var spawn_point_count = 4
@export var radius = 150


func _process(delta: float) -> void:
	#handle death
	if health <= 0:
		die()
	
	#handle getting player position
	#var root_node = get_parent()
	#var child_two = root_node.get_node("Player")
	
	#var child_two_position = child_two.global_position
	#print (" Child_Two is at position: " + str(child_two_position))
	
	#handle bullets
	if not paused:
		var new_rotation = rotater.rotation_degrees + rotate_speed * delta
		rotater.rotation_degrees = fmod(new_rotation, 360)

func _on_shoot_timer_timeout() -> void:
	if not paused:
		if is_reg_enemy:
			for s in rotater.get_children():
				var bullet = BULLET.instantiate()
				
				get_tree().root.add_child(bullet)
				bullet.position = s.global_position
				bullet.rotation = s.global_rotation
