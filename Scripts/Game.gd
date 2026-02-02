extends Node2D

var current_background_number = 0
var background_list = []
var background_passed = false
var current_background
var next_background

@onready var back_player = $BackgroundAnim
@onready var back_light_forest_1 = $BackgroundAnim/Background1
@onready var back_light_forest_2 = $BackgroundAnim/Background2
@onready var desert = get_node("BackgroundAnim/Desert")
@onready var fall = get_node("BackgroundAnim/Fall")
@onready var forest = get_node("BackgroundAnim/Forest")
@onready var castle = get_node("BackgroundAnim/Castle")
@onready var grass = get_node("BackgroundAnim/Grass")
@onready var portal_sound = get_node("PortalOpen")

#Specific section just for Popup
var check_for_ads = false
#Specific section just for Popup


@onready var alien = get_node("Alien")
@onready var timer_replay = get_node("Timer")
@onready var label = get_node("First_Control/Control/Score")

var points = 0
var state = 1

const PLAYING = 1
const LOST = 2

var is_castle = false


func _ready():
	# This is the main function
	background_list = [
		{back_light_forest_1: back_light_forest_1, back_light_forest_2: back_light_forest_2},
		{back_light_forest_1: back_light_forest_1, back_light_forest_2: back_light_forest_2},
		{back_light_forest_1: desert, back_light_forest_2: desert},
		{back_light_forest_1: fall, back_light_forest_2: fall},
		{back_light_forest_1: forest, back_light_forest_2: forest},
		{back_light_forest_1: grass, back_light_forest_2: grass},
		{back_light_forest_1: castle, back_light_forest_2: castle}
	]
	

func background_switch():
	#IMPORTANT VARIABLE
	current_background_number += 1
	
	#After it iterates through every background in the list
	if current_background_number >= background_list.size():
		current_background_number = 0
		
		#These will control the current and next background/ switching the background
	current_background = background_list[current_background_number]
	next_background = background_list[(current_background_number + 1) % background_list.size()]
	
	
	#same thing as the last if except it checks if there IS a castle and then switches to desert
	if current_background_number == background_list.size() - 1:
		back_light_forest_1.texture = desert.texture
		back_light_forest_2.texture = desert.texture
		is_castle = true
		
		#hides the backgrounds temporarily (if the list is ever increased you will need to compare the list's size to the list's size - 2 integer
		if background_list.size() > 5 and not background_passed:
			background_list = background_list.slice(2)
			background_passed = true
		
		#if it is not a special case then it will just go to the next texture in the background
	else:
		back_light_forest_1.texture = next_background[back_light_forest_1].texture
		back_light_forest_2.texture = next_background[back_light_forest_2].texture
		is_castle = false

#Function happens when alien stops
func die():
	HS.points = points
	alien.apply_impulse(Vector2(0,1000), Vector2(0,0))
	get_node("BackgroundAnim").stop()
	state = LOST
	timer_replay.start()
	get_node("Sounds/SoundHit").play()
	GlobalAds.times_played += 1

#Counts the points
func _pointage():
	points += 1
	label.set_text(str(points))
	get_node("Sounds/SoundScore").play()
	if points % 5 == 0:
		portal_sound.play()
		background_switch()
	

#Timer for game over
func _on_Timer_timeout():
# warning-ignore:return_value_discarded
	get_tree().change_scene_to_file("res://Scenes/GameOver.tscn")
