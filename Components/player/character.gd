extends Node2D

@export var min_x = 1400
@export var max_x = 2200;
@export var min_y = 450;
@export var max_y = 1050;

var unit_y = 150
var unit_x = 200

var actions = [
	"up",
	"down",
	"left",
	"right",
	"drink_left",
	"drink_right",
	"growl_left",
	"growl_right",
]

func _ready():
	position.y = (min_y + max_y) / 2
	position.x = (min_x + max_x) / 2
	

var textures = {
	'normal': preload('res://Components/vampire/vampire.png'),
	'reflection': preload('res://Components/vampire/vampire.png'),
	'drink': preload('res://Components/vampire/vampire_drink.png'),
	'growl': preload('res://Components/vampire/vampire_growl.png'),
}

func do_action(action, reflection=false, sound=true):
	var check = false
	$Sprite2D.texture = textures['reflection' if reflection else 'normal']
	$Sprite2D.scale.x = 1
	match(action):
		"up":    
			check = min_y <= position.y - unit_y
			position.y = max(min_y, position.y-unit_y)
			if !reflection && sound: AudioManager.sound_play('step')
		"down":  
			check = max_y >= position.y + unit_y
			position.y = min(max_y, position.y+unit_y)
			if !reflection && sound: AudioManager.sound_play('step')
		"left":  
			check = min_x <= position.x - unit_x
			position.x = max(min_x, position.x-unit_x)
			if !reflection && sound: AudioManager.sound_play('step')
		"right": 
			check = max_x >= position.x + unit_x
			position.x = min(max_x, position.x+unit_x)
			if !reflection && sound: AudioManager.sound_play('step')
		"drink_left":
			$Sprite2D.texture = textures['drink']
			check = true
			if !reflection && sound: AudioManager.sound_play('drink')
		"drink_right":
			$Sprite2D.texture = textures['drink']
			$Sprite2D.scale.x = -1
			check = true
			if !reflection && sound: AudioManager.sound_play('drink')
		"growl_left":
			$Sprite2D.texture = textures['growl']
			check = true
			if !reflection && sound: AudioManager.sound_play('growl')
		"growl_right":
			$Sprite2D.texture = textures['growl']
			$Sprite2D.scale.x = -1
			check = true
			if !reflection && sound: AudioManager.sound_play('growl')
		
	return check
	
func get_status(pos, action, reflection=false):
	var status = {};
	status.y = int((pos.y - min_y) / unit_y) +1
	status.x = int((pos.x - min_x) / unit_x) +1
	status.action = action
	if reflection:
		status.x = 6 - status.x
		if(status.action.contains('_left')):
			status.action = status.action.replace('_left','_right')
		else:
			status.action = status.action.replace('_right', '_left')
	return status

func ghost_image():
	$Sprite2D.modulate = Color(0,.5,1)
