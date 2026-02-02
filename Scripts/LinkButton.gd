extends LinkButton



func _on_LinkButton_pressed():
	var url = "https://artgaminghelp.wixsite.com/my-site-1"
	OS.shell_open(url)
