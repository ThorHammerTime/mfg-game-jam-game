extends Node2D

@onready var player: CharacterBody2D = $Player
@onready var crank: Node2D = $Player/Crank

@onready var enemy: Area2D = $"Enemies/Regular Enemies/Enemy"
@onready var enemy_2: Area2D = $Enemies/Enemy2
@onready var enemy_3: Area2D = $"Enemies/Regular Enemies/Enemy3"
@onready var enemy_4: Area2D = $"Enemies/Regular Enemies/Enemy4"
@onready var enemy_5: Area2D = $"Enemies/Regular Enemies/Enemy5"
@onready var enemy_6: Area2D = $"Enemies/Regular Enemies/Enemy6"

@onready var gnome: Area2D = $Enemies/Gnomes/Gnome
@onready var gnome_2: Area2D = $Enemies/Gnomes/Gnome2
@onready var gnome_3: Area2D = $Enemies/Gnomes/Gnome3
@onready var gnome_4: Area2D = $Enemies/Gnomes/Gnome4
@onready var gnome_5: Area2D = $Enemies/Gnomes/Gnome5
@onready var gnome_6: Area2D = $Enemies/Gnomes/Gnome6

@onready var victory_screen: Control = $Player/VictoryScreen

@onready var timer: Timer = $Timer

func _on_timer_timeout() -> void:
	print("timer ended")
	
	crank.visible = true
	
	player.randomize_upgrades()
	
	player.pause()
	enemy.pause()
	enemy_2.pause()
	enemy_3.pause()
	enemy_4.pause()
	enemy_5.pause()
	enemy_6.pause()
	
	gnome.pause()
	gnome_2.pause()
	gnome_3.pause()
	gnome_4.pause()
	gnome_5.pause()
	gnome_6.pause()

func _on_button_pressed() -> void:
	crank.visible = false
	
	player.unpause()
	
	enemy.unpause()
	enemy_2.unpause()
	enemy_3.unpause()
	enemy_4.unpause()
	enemy_5.unpause()
	enemy_6.unpause()
	
	gnome.unpause()
	gnome_2.unpause()
	gnome_3.unpause()
	gnome_4.unpause()
	gnome_5.unpause()
	gnome_6.unpause()
	
	player.can_upgrade = true
	
	timer.start()

func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("Bullet"):
		area.queue_free()

func _process(delta: float) -> void:
	if enemy.is_alive == false and enemy_2.is_alive == false and enemy_3.is_alive == false:
		if enemy_4.is_alive == false and enemy_5.is_alive == false and enemy_6.is_alive == false:
			if gnome.is_alive == false and gnome_2.is_alive == false and gnome_3.is_alive == false: 
				if gnome_4.is_alive == false and gnome_5.is_alive == false and gnome_6.is_alive == false:
					victory_screen.visible = true
