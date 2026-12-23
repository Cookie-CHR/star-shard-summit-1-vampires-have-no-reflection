extends Node

#var n_levels = 8
#var level_src = "file"

var on_pause = false
var not_playing = false

func reset():
	on_pause = false
	not_playing = false

func _input(event):
	if event.is_action_pressed('pause'):
		on_pause = !on_pause
