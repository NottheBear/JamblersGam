extends Node2D

@onready var timer: Timer = $Timer
@export var sprites: Array[Sprite2D] = []

var the_hits: Array[Sprite2D] = []
func gamble():
	var sprite_to_use: Sprite2D = sprites.pick_random()
	sprite_to_use.show()
	the_hits.append(sprite_to_use)
	if the_hits.size() > 3:
		the_hits.clear()
	if the_hits.size() == 3:
		if the_hits[0] == the_hits[1] and the_hits[1] == the_hits[2]:
			print("jackpot o algo")
			the_hits.clear()
			
		
	# ok so i wanna put the sprite_to_use into memory, so if the 3 are sprite_to_use its jackpot yk?
	#save it
		
func pre_gamble():
	$Spin.play()
	for i in 10:
		var sprite_to_use: Sprite2D = sprites.pick_random()
		sprite_to_use.show()
		await get_tree().create_timer(0.08).timeout
		sprite_to_use.hide()
	return
		
		
