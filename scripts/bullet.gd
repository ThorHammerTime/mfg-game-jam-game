extends Node2D

#FOR SOME REASON WHEN THE UPGRADE HAPPENS ALL THE ADD TIME STUFF HAPPENS BUT THE RANGE
#DOESN'T ACTUALLY INCREASE. WTF!

@onready var timer: Timer = $Timer

@export var speed := 400

@export var will_fire : bool = true

var damage := 1
var time : int = 1


func _process(delta: float) -> void:
	if will_fire:
		var dir = transform.x
		position += dir * speed * delta
	
	print(timer.time_left)

func _on_timer_timeout() -> void:
	if will_fire:
		print("bullet freed")
		queue_free()

func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("Enemy"):
		if area.is_alive:
			area.health -= damage
			area.damage()
			if will_fire:
				queue_free()

func add_time():
	time += 1
	
	print("bullet add_time")

func fired():
	timer.wait_time = time
	timer.start()
