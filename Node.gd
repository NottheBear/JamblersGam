extends Node2D

var is_spinning = false
## Called when the node enters the scene tree for the first time.
#func _ready() -> void:
	#pass # Replace with function body.
#
#
## Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
	#pass
func gamble_all_three():
	$Node2D.pre_gamble()
	$"2 gamble item".pre_gamble()
	await $"3rd".pre_gamble()
func _on_button_pressed() -> void:
	if is_spinning:
		return
	is_spinning = true
	
	await gamble_all_three()
	$Node2D.gamble()
	$"2 gamble item".gamble()
	$"3rd".gamble()
	is_spinning = false
