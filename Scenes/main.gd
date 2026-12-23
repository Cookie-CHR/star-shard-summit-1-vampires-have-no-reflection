extends Node2D

var vampire_status = [];
var player_status = [];

var vampire_scn = preload("res://Components/vampire/vampire.tscn")


func _process(_delta):
	if Global.on_pause || Global.not_playing:
		$Timer.paused = true
	else:
		$Timer.paused = false

func compare_status():
	return \
		player_status.x == vampire_status.x && \
		player_status.y == vampire_status.y && \
		(['left','right','up','down'].has(player_status.action) && ['left','right','up','down'].has(vampire_status.action) \
		 || player_status.action == vampire_status.action)
		
func _on_update_v(status):
	vampire_status = status
	$Timer.start();
	
func _on_update_p(status):
	player_status = status
	if(compare_status()):
		$Timer.stop()

func _on_timer_timeout() -> void:
	Global.not_playing = true;
	MusicPlayer.stop()
	$bad_end.show()
	
	await get_tree().create_timer(1).timeout
	var check_v = vampire_scn.instantiate()
	check_v.do_action(vampire_status.action, false, false)
	add_child(check_v)
	check_v.ghost_image();
	check_v.position.x = $Vampire.position.x
	check_v.position.y = $Vampire.position.y
	await get_tree().create_timer(1).timeout
	var initial_x = check_v.position.x
	
	var fraction = 40
	for i in range(0,fraction):
		await get_tree().create_timer(2/fraction).timeout
		check_v.scale.x -= (2.0/fraction);
		check_v.position.x += (2400 - 2*initial_x)/fraction
	
	await get_tree().create_timer(1).timeout
	AudioManager.change_music("Intro");
	AudioManager.sound_play('crowdbooing')
	get_tree().change_scene_to_file("res://Scenes/bad_ending.tscn")
	
	#print(player_status == vampire_status)
