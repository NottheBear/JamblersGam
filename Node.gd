extends Node2D

var is_spinning = false
@onready var gambles: Array = [$"gamble 1", $"gamble 2", $"gamble 3"]
@onready var item_list: ItemList = $Control/ItemList
func gamble_all_three():
	$"gamble 1".pre_gamble()
	$"gamble 2".pre_gamble()
	await $"gamble 3".pre_gamble()
func _on_button_pressed() -> void:
	global.the_hits.clear()
	if is_spinning:
		return
	else:
		is_spinning = true
	await gamble_all_three()
	#$"gamble 1".gamble()
	#$"gamble 2".gamble()
	#$"gamble 3".gamble()
	for g in gambles:
		g.gamble()
		
		if g.sprite_to_use != null:
			item_list.add_item(g.sprite_to_use.name, g.sprite_to_use.texture)

	is_spinning = false
	
