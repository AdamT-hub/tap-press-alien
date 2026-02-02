extends Label

func _ready():
	HS.highscore_update()
	set_text(str(HS.highscore))
	if HS.points == HS.highscore:
		HS.highscore_save()
