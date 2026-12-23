extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready():
	if Global.level_src == "file":
		for i in range(Global.n_levels):
			print(i)
