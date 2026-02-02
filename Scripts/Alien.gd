extends RigidBody2D

var scene
@onready var timer = get_node("Timer")

func _ready():
	$AnimatedSprite2D.play("Idle")
	#set_process_input checks for input (user touch)
	set_process_input(true)
	scene = get_tree().get_current_scene()
	
func _input(event):
	if event.is_action_pressed("touch"):
		on_touch()
		
func on_touch():
	#This code is where the actual magic happens
	if scene.state == scene.PLAYING:
		$AnimatedSprite2D.play("Fly")
		apply_impulse(Vector2(0, -520), Vector2(0,0))
		get_node("SoundFly").play()
		timer.start()

func _on_Timer_timeout():
	$AnimatedSprite2D.play("Idle")
