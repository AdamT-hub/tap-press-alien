extends Label

func _ready():
	if HS.highscore_load_checked == false:
		HS.highscore_load()
		HS.highscore_load_checked = true
	set_text(str(HS.highscore))
