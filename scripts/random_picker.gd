extends Node2D
class_name random_picker

@export var items_list: Array[Resource] = []

func pick_random_item(items_array: Array = items_list):
	var chosen_value = null
	if items_array.size() > 0:
		#1. Calculate overall chance
		var overall_chance : int = 0
		for item in items_array:
			if item.can_be_picked:
				overall_chance += item.pick_chance
		#2. Generate random number
		var random_number = randi() % overall_chance
		#3. Pick a random item
		var offset : int = 0
		for item in items_array:
			if item.can_be_picked:
				if random_number < item.pick_chance + offset:
					chosen_value = item.value
					break
				else:
					offset += item.pick_chance
	#4. Return the value
	return chosen_value
