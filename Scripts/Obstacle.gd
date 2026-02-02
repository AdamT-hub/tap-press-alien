extends Node2D


var vel = -400

var scene
@onready var point = get_node("Point")

func _ready():
	scene = get_tree().get_current_scene()
	set_process(true)
	
func _process(delta):
	#This code checks if the game is running (PLAYING) and then changes its position via the velocity and delta
		if scene.state == scene.PLAYING:
			set_position(get_position() + Vector2(vel * delta, 0))
	# This here will delete the obstacle once it passes the screen (once it passes out of the screen)
		if get_position().x < -100:
			queue_free()

func _on_Area2D_body_entered(body):
	#Checks if the body which hit it is "Alien" and then makes the alien die
	if body.get_name() == "Alien":
		scene.die()
		

func _on_Point_body_entered(body):
	#This is different from the one before as it will check if the alien passed the obstacle (passed the point collision shape) and then does the point function
	if body.get_name() == "Alien":
		scene._pointage()
