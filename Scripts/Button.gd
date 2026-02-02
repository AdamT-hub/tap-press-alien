extends Button

@onready var planet1 = get_parent().get_node("/Planet01")
@onready var planet2 = get_parent().get_node("/Planet01/Planet2")

func _ready():
	pass

func _on_Button_pressed():
	#planet1
	GlobalAds.emit_signal("hide_banner")
	await get_tree().create_timer(2.0).timeout
	get_tree().change_scene_to_file("res://Scenes/Game.tscn")
