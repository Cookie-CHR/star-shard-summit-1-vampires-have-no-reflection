extends Node2D

var time_unit = 1
var time_unit_fast = .5

func _ready():
	for child in get_children():
		if(child is Label):
			child.text = child.text.to_upper()
	await get_tree().create_timer(time_unit_fast).timeout
	$Label0_1.show()
	await get_tree().create_timer(time_unit_fast).timeout
	$Label0_2.show()
	await get_tree().create_timer(time_unit_fast).timeout
	$Label0_3.show()
	await get_tree().create_timer(time_unit).timeout
	$Shape1.hide()
	await get_tree().create_timer(time_unit_fast).timeout
	$Label1_1.show()
	await get_tree().create_timer(time_unit_fast).timeout
	$Label1_2.show()
	await get_tree().create_timer(time_unit).timeout
	$Shape2.hide()
	await get_tree().create_timer(time_unit_fast).timeout
	$Label2_1.show()
	await get_tree().create_timer(time_unit_fast).timeout
	$Label2_2.show()
	await get_tree().create_timer(time_unit).timeout
	$Shape3.hide()
	await get_tree().create_timer(time_unit_fast).timeout
	$Label3_1.show()
	await get_tree().create_timer(time_unit_fast).timeout
	$Label3_2.show()
	
