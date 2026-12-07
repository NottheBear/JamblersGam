extends Node2D

@onready var timer: Timer = $Timer
@export var sprites: Array[Sprite2D] = []
func gamble():
	var chance = 0.34

	var sprite_to_use: Sprite2D = sprites.pick_random()
	sprite_to_use.show()
	#timer.start()
		#await timer.timeout
		#sprite_to_use.hide()
		
func pre_gamble():
	$Spin.play()
	for i in 10:
		var sprite_to_use: Sprite2D = sprites.pick_random()
		sprite_to_use.show()
		await get_tree().create_timer(0.05).timeout
		sprite_to_use.hide()
	return
		
		
