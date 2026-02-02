extends Button

func _ready():
	pass

func _on_Settings_pressed():
	get_tree().change_scene_to_file("res://Scenes/Settings.tscn")
