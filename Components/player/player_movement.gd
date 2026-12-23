extends "character.gd"

signal update_player

func _input(event):
	if !(Global.on_pause || Global.not_playing):
		for action in actions:
			if event.is_action_pressed(action):
				do_action(action, true)
				emit_signal('update_player', get_status(position, action, true))
