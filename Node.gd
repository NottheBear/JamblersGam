extends Node2D

var is_spinning = false

func gamble_all_three():
	$"gamble 1".pre_gamble()
	$"gamble 2".pre_gamble()
	await $"gamble 3".pre_gamble()
func _on_button_pressed() -> void:
	if is_spinning:
		return
	else:
		is_spinning = true
	
	await gamble_all_three()
	$"gamble 1".gamble()
	$"gamble 2".gamble()
	$"gamble 3".gamble()
	is_spinning = false
