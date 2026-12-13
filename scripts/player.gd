extends CharacterBody2D

@onready var gun: Node2D = $Gun

@onready var sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var game_over_screen: Control = $GameOverScreen

@onready var paused_ui: Control = $PausedUI
@onready var upgrade_1: Button = $"PausedUI/Upgrade 1"
@onready var upgrade_2: Button = $"PausedUI/Upgrade 2"
@onready var upgrade_3: Button = $"PausedUI/Upgrade 3"
@onready var upgrade_1_sprite: Sprite2D = $"PausedUI/Upgrade 1/Upgrade1Sprite"
@onready var upgrade_2_sprite: Sprite2D = $"PausedUI/Upgrade 2/Upgrade2Sprite"
@onready var upgrade_3_sprite: Sprite2D = $"PausedUI/Upgrade 3/Upgrade3Sprite"

@onready var heart_1: Sprite2D = $Hearts/Heart1
@onready var heart_2: Sprite2D = $Hearts/Heart2
@onready var heart_3: Sprite2D = $Hearts/Heart3
@onready var heart_4: Sprite2D = $Hearts/Heart4
@onready var heart_5: Sprite2D = $Hearts/Heart5
@onready var heart_6: Sprite2D = $Hearts/Heart6
@onready var heart_7: Sprite2D = $Hearts/Heart7
@onready var heart_8: Sprite2D = $Hearts/Heart8
@onready var heart_9: Sprite2D = $Hearts/Heart9
@onready var heart_10: Sprite2D = $Hearts/Heart10


@export var speed = 200
var health := 3
var paused : bool = false
const max_health = 10

var can_upgrade : bool = true

@export var items_array: Array[Resource] = []
#const RandomPicker = preload("uid://d2svdpbo5u08i")



func _physics_process(delta: float) -> void:
	if not paused:
		handle_movement()
		
		move_and_slide()

func _process(delta: float) -> void:
	if gun.rotation_degrees > 90 and gun.rotation_degrees < 270:
		sprite_2d.flip_h = true
		#print("flipped")
	else:
		sprite_2d.flip_h = false
		#sprint("not flipped")
	
	if health > max_health:
		health = max_health
	
	#handles heart meter
	if health == 10:
		heart_1.visible = true
		heart_2.visible = true
		heart_3.visible = true
		heart_4.visible = true
		heart_5.visible = true
		heart_6.visible = true
		heart_7.visible = true
		heart_8.visible = true
		heart_9.visible = true
		heart_10.visible = true
	if health == 9:
		heart_1.visible = true
		heart_2.visible = true
		heart_3.visible = true
		heart_4.visible = true
		heart_5.visible = true
		heart_6.visible = true
		heart_7.visible = true
		heart_8.visible = true
		heart_9.visible = true
		heart_10.visible = false
	if health == 8:
		heart_1.visible = true
		heart_2.visible = true
		heart_3.visible = true
		heart_4.visible = true
		heart_5.visible = true
		heart_6.visible = true
		heart_7.visible = true
		heart_8.visible = true
		heart_9.visible = false
		heart_10.visible = false
	if health == 7:
		heart_1.visible = true
		heart_2.visible = true
		heart_3.visible = true
		heart_4.visible = true
		heart_5.visible = true
		heart_6.visible = true
		heart_7.visible = true
		heart_8.visible = false
		heart_9.visible = false
		heart_10.visible = false
	if health == 6:
		heart_1.visible = true
		heart_2.visible = true
		heart_3.visible = true
		heart_4.visible = true
		heart_5.visible = true
		heart_6.visible = true
		heart_7.visible = false
		heart_8.visible = false
		heart_9.visible = false
		heart_10.visible = false
	if health == 5:
		heart_1.visible = true
		heart_2.visible = true
		heart_3.visible = true
		heart_4.visible = true
		heart_5.visible = true
		heart_6.visible = false
		heart_7.visible = false
		heart_8.visible = false
		heart_9.visible = false
		heart_10.visible = false
	if health == 4:
		heart_1.visible = true
		heart_2.visible = true
		heart_3.visible = true
		heart_4.visible = true
		heart_5.visible = false
		heart_6.visible = false
		heart_7.visible = false
		heart_8.visible = false
		heart_9.visible = false
		heart_10.visible = false
	if health == 3:
		heart_1.visible = true
		heart_2.visible = true
		heart_3.visible = true
		heart_4.visible = false
		heart_5.visible = false
		heart_6.visible = false
		heart_7.visible = false
		heart_8.visible = false
		heart_9.visible = false
		heart_10.visible = false
	if health == 2:
		heart_1.visible = true
		heart_2.visible = true
		heart_3.visible = false
		heart_4.visible = false
		heart_5.visible = false
		heart_6.visible = false
		heart_7.visible = false
		heart_8.visible = false
		heart_9.visible = false
		heart_10.visible = false
	if health == 1:
		heart_1.visible = true
		heart_2.visible = false
		heart_3.visible = false
		heart_4.visible = false
		heart_5.visible = false
		heart_6.visible = false
		heart_7.visible = false
		heart_8.visible = false
		heart_9.visible = false
		heart_10.visible = false
	
	
	
	#handle upgrades
	
	#common upgrades
		#+1 health
	
	
	if upgrade_1.text == "+1 Health":
		upgrade_1_sprite.modulate = Color(1.0, 0.0, 0.0, 1.0)
	if upgrade_2.text == "+1 Health":
		upgrade_2_sprite.modulate = Color(1.0, 0.0, 0.0, 1.0)
	if upgrade_3.text == "+1 Health":
		upgrade_3_sprite.modulate = Color(1.0, 0.0, 0.0, 1.0)
	#+ range
	if upgrade_1.text == "Add Range":
		upgrade_1_sprite.modulate = Color(1.0, 0.0, 0.0, 1.0)
	if upgrade_2.text == "Add Range":
		upgrade_2_sprite.modulate = Color(1.0, 0.0, 0.0, 1.0)
	if upgrade_3.text == "Add Range":
		upgrade_3_sprite.modulate = Color(1.0, 0.0, 0.0, 1.0)
	
	#uncommon upgrades
	if upgrade_1.text == "Uncommon":
		upgrade_1_sprite.modulate = Color(1.0, 0.517, 0.0, 1.0)
	if upgrade_2.text == "Uncommon":
		upgrade_2_sprite.modulate = Color(1.0, 0.517, 0.0, 1.0)
	if upgrade_3.text == "Uncommon":
		upgrade_3_sprite.modulate = Color(1.0, 0.517, 0.0, 1.0)
	
	#rare upgrades
	if upgrade_1.text == "Machine Gun":
		upgrade_1_sprite.modulate = Color(0.717, 0.0, 1.0, 1.0)
	if upgrade_3.text == "Machine Gun":
		upgrade_3_sprite.modulate = Color(0.717, 0.0, 1.0, 1.0)
	if upgrade_2.text == "Machine Gun":
		upgrade_2_sprite.modulate = Color(0.717, 0.0, 1.0, 1.0)

func handle_movement():
	var direction_x := Input.get_axis("left", "right")
	if direction_x:
		velocity.x = direction_x * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
	
	var direction_y := Input.get_axis("up", "down")
	if direction_y:
		velocity.y = direction_y * speed
	else:
		velocity.y = move_toward(velocity.y, 0, speed)

func damage():
	print(health)
	animation_player.play("damage")
	if health <= 0:
		die()

func die():
	pause()
	game_over_screen.visible = true

func pause():
	paused = true
	paused_ui.visible = true
	gun.paused = true

func unpause():
	paused = false
	paused_ui.visible = false
	gun.paused = false


func _on_reset_button_pressed() -> void:
	get_tree().reload_current_scene()

func randomize_upgrades():
	var rand_picker = random_picker.new()
	
	var upgrade1upgrade = rand_picker.pick_random_item(items_array)
	var upgrade2upgrade = rand_picker.pick_random_item(items_array)
	var upgrade3upgrade = rand_picker.pick_random_item(items_array)
	
	upgrade_1.text = upgrade1upgrade
	upgrade_2.text = upgrade2upgrade
	upgrade_3.text = upgrade3upgrade

func _on_upgrade_1_pressed() -> void:
	if can_upgrade:
		#common
		if upgrade_1.text == "+1 Health":
			health += 1
			can_upgrade = false
		if upgrade_1.text == "Add Range":
			gun.add_time()
			print("upgrade pressed")
			can_upgrade = false
		
		#uncommon
		
		
		#rare
		if upgrade_1.text == "Machine Gun":
			gun.is_machine_gun = true
			can_upgrade = false

func _on_upgrade_2_pressed() -> void:
	if can_upgrade:
		#common
		if upgrade_2.text == "+1 Health":
			health += 1
			can_upgrade = false
		if upgrade_2.text == "Add Range":
			gun.add_time()
			print("upgrade pressed")
			can_upgrade = false
		#uncommon
		
		
		#rare
		if upgrade_2.text == "Machine Gun":
			gun.is_machine_gun = true
			can_upgrade = false

func _on_upgrade_3_pressed() -> void:
	if can_upgrade:
		#common
		if upgrade_3.text == "+1 Health":
			health += 1
			can_upgrade = false
		if upgrade_3.text == "Add Range":
			gun.add_time()
			print("upgrade pressed")
			can_upgrade = false
		#uncommon
		
		
		#rare
		if upgrade_3.text == "Machine Gun":
			gun.is_machine_gun = true
			can_upgrade = false
