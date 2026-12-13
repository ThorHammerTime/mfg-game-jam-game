extends Node2D

@onready var timer: Timer = $Timer

@export var speed := 400

var damage := 1
@export var time = 1

func _ready() -> void:
	timer.wait_time = time

func _process(delta: float) -> void:
	var dir = transform.x
	position += dir * speed * delta

func _on_timer_timeout() -> void:
	queue_free()

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		body.health -= damage
		body.damage()
		queue_free()
