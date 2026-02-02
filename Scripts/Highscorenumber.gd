extends Label

var highscore_load_checked = false
var points = 0
var highscore = 0

var con = ConfigFile.new()
var path = "user://Player.cfg"

func highscore_update():
	if HS.points > HS.highscore:
		HS.highscore = HS.points

func highscore_load():
	con.load(path)
	HS.highscore = con.get_value("game", "highscore", 0)

func highscore_save():
	con.load(path)
	con.set_value("game", "highscore", HS.highscore)
	con.save(path)
