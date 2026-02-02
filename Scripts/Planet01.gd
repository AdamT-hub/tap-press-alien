extends Sprite2D

@onready var planet2 = get_parent().get_node("Planet2")
@onready var audio_player = $AudioStreamPlayer

# Called when the node enters the scene tree for the first time.
func _ready():
	pass 

func _on_Play_pressed():
	self.visible = false
	planet2.visible = true
	audio_player.play()
	
