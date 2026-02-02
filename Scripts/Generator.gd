extends Marker2D

@onready var obstacle = preload("res://Scenes/Obstacle.tscn")

var new_obstacle

func _ready():
	randomize()

func _on_Timer_timeout():
	new_obstacle = obstacle.instantiate()
	new_obstacle.set_position(get_position() + Vector2(0, randf_range(-350, 700)))
	get_owner().add_child(new_obstacle)
