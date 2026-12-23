extends Node2D

# Called when the node enters the scene tree for the first time.
func _ready():
	for child in get_children():
		if child.name == "Play":
			child.connect("pressed", play)
		if child.name == "Intro":
			child.connect("pressed", to_intro)
		if child.name == "intro_2":
			child.connect("pressed", to_intro_2)
		if child.name == "Instructions":
			child.connect("pressed", instructions)
		if child.name == "Reset":
			child.connect("pressed", reset)
		if child.name == "Credits":
			child.connect("pressed", credits)
		if child.name == "Menu":
			child.connect("pressed", menu)
		
		
		if child.name.is_valid_int():
			child.connect("pressed", to_level.bind(child.name))


func play():
	_go_to_scene('main');
	
func to_intro():
	_go_to_scene('intro');
func to_intro_2():
	_go_to_scene('intro_2');
	
func reset():
	Global.reset()
	play();

func credits():
	_go_to_scene('credits');

func instructions():
	_go_to_scene('instructions');
	
func menu():
	_go_to_scene('menu');

func mute_unmute(child):
	child.mute_unmute()

#func map():
#	_go_to_scene('map');

func to_level(x):
	_go_to_scene('levels/level_'+(str(x)))




func _go_to_scene(scene, silent_change=false):
	if not silent_change: AudioManager.sound_play("tick")
	match scene:
		"menu", "credits", "instructions", "map":
			AudioManager.change_music("Wrapper");
		"intro","intro_2":
			AudioManager.change_music("Intro");
		_:
			AudioManager.change_music("Gameplay");
	
	get_tree().change_scene_to_file("res://Scenes/"+scene+".tscn")
