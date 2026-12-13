extends Area2D

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var sprite: Sprite2D = $Sprite2D
@onready var explosion_timer: Timer = $ExplosionTimer
@onready var move_timer: Timer = $MoveTimer
@onready var explode_animator: AnimationPlayer = $ExplodeAnimator

var health := 2
var is_alive : bool = true
var paused : bool = false

@export var is_damaging : bool = false

var player_is_in_range : bool = false

func _ready() -> void:
	position.x = randf_range(-1240.0, 1240.0)
	position.y = randf_range(-952.0, 952.0)

func _process(delta: float) -> void:
	if health <= 0:
		die()
	
	if position.x < -1240.0:
		position.x = -1240.0
	if position.x > 1240.0:
		position.x = 1240.0
	if position.y < -952:
		position.y = -952
	if position.y > 952:
		position.y = 952
	
	if not paused:
		var random : int = randf_range(1, 4)
		if random == 1:
			#up
			position.y -= 10
		if random == 2:
			#down
			position.y += 10
		if random == 3:
			#left
			position.x -= 10
		if random == 4:
			#right
			position.x += 10
	
	if not paused:
		if player_is_in_range:
			explode_animator.play("explode")
		else:
			explode_animator.play("RESET")

func damage():
	animation_player.play("damage")

func die():
	is_alive = false
	sprite.visible = false

func pause():
	paused = true

func unpause():
	if is_alive:
		paused = false

func _on_explosion_area_body_entered(body: Node2D) -> void:
	if not paused:
		if is_alive:
			if body.is_in_group("Player"):
				player_is_in_range = true
				await get_tree().create_timer(1).timeout
				
				if player_is_in_range:
					body.health -= 1
					body.damage()
					
					die()

func _on_explosion_area_body_exited(body: Node2D) -> void:
	if not paused:
		if is_alive:
			if body.is_in_group("Player"):
				player_is_in_range = false
