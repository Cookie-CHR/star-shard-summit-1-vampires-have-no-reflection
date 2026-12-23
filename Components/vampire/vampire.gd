extends "../player/character.gd"

var rng = RandomNumberGenerator.new()
signal update_vampire

func _process(_delta):
	if Global.on_pause || Global.not_playing:
		$Timer.paused = true
	else:
		$Timer.paused = false

func _on_timer_timeout() -> void:
	var check = false
	var action = null
	while(!check):
		action = actions[rng.randi_range(0,actions.size()-1)]
		check = do_action(action)
		
	if(action != null):
		emit_signal('update_vampire', get_status(position, action))
