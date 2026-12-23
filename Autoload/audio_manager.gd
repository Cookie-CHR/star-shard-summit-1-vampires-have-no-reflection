extends Node

var music_mute = false
var sound_mute = false

var musics = {  
	"Wrapper":  "res://Audio/Music/Trio for Piano Violin and Viola.mp3",\
	"Intro":  "res://Audio/Music/Ghost Dance.mp3",\
	"Gameplay":   "res://Audio/Music/Dance of the Sugar Plum Fairy.mp3",
}

var curr_music = musics["Wrapper"]

func _ready():
	if not music_mute:
		MusicPlayer.set_stream(load(curr_music))
		MusicPlayer.play()

func sound_mute_unmute():
	sound_mute = not sound_mute

func music_mute_unmute():
	if (music_mute):
		music_mute = false
		MusicPlayer.play()
	else:
		music_mute = true
		MusicPlayer.stop()


func change_music(key):
	if(not music_mute):
		if key in musics.keys():
			var new_music = musics[key]
			if curr_music != new_music:
				curr_music = new_music
				MusicPlayer.stop()
				MusicPlayer.set_stream(load(new_music))
				MusicPlayer.play()
	


func sound_play(sound):
	if(not sound_mute):
		SoundPlayer.stream = load("res://Audio/Sounds/"+sound+".mp3")
		SoundPlayer.play()
	
