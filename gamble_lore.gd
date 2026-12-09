extends Node2D

@onready var timer: Timer = $Timer
@export var sprites: Array[Sprite2D] = []
var sprite_to_use: Sprite2D = null
func gamble():
	if sprite_to_use != null:
		sprite_to_use.hide()
	sprite_to_use = sprites.pick_random()
	sprite_to_use.show()
	global.the_hits.append(sprite_to_use)
	if global.the_hits.size() == 3: 
		if str(global.the_hits[0])[0] == str(global.the_hits[1])[0] and str(global.the_hits[0])[0] == str(global.the_hits[2])[0]:
			print("jackpot o algo")
			global.the_hits.clear() 
	
	
		
func pre_gamble():
	if sprite_to_use != null:
		sprite_to_use.hide()
	$Spin.play()
	for i in 10:
		var sprite_to_use: Sprite2D = sprites.pick_random()
		sprite_to_use.show()
		await get_tree().create_timer(0.08).timeout
		sprite_to_use.hide()
	return
		
		
