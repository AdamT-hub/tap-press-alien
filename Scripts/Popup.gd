extends Window

var player_data = ConfigFile.new()
var path = "user://Player.cfg"
var terms_checked = false
var privacy_checked = false
var tfua_checked = false
var popup_shown_GLOBAL = false
var really_checked = false

@onready var terms = get_node("ColorRect/Terms Of Use")
@onready var privacy = get_node("ColorRect/Privacy Policy")
@onready var continue_button = get_node("ColorRect/Continue")

func _ready():
	if player_data.load(path) == OK:
		if should_show_popup():
			popup()
	
			continue_button.disabled = true
		else:
			if GlobalAds.banner_start == false:
				GlobalAds.emit_signal("start_ads")
				GlobalAds.banner_start = true
	else:
		player_data.save(path)
		popup()
		continue_button.disabled = true
	
func should_show_popup():
	
	if player_data.load(path) == OK:
		var popup_shown_exists = player_data.has_section_key("popup", "popup_shown")
		popup_shown_GLOBAL = player_data.get_value("popup", "popup_shown", null)
		
		if popup_shown_exists:
			# If the popup_shown key exists, return its value
			var really_checked = true
			return false
		else:
			# If the popup_shown key doesn't exist, return true to show the Popup
			return true
	else:
		# If the file doesn't exist, return true to show the Popup
		return true

# Function to mark the Popup as shown
func mark_popup_as_shown():
		player_data.set_value("popup", "popup_shown", true)
		player_data.save(path)
		
func _on_checkbox_toggled():
	terms_checked = terms.button_pressed == true
	privacy_checked = privacy.button_pressed == true
	
	continue_button.disabled = not (terms_checked and privacy_checked)
	
func _on_Continue_pressed():
		mark_popup_as_shown()
		hide()
		if tfua_checked == true:
			GlobalAds.tfua_was_checked = true
			GlobalAds.emit_signal("tfua_checked")
		else:
			GlobalAds.tfua_was_checked = false
			GlobalAds.emit_signal("tfua_checked")
		GlobalAds.emit_signal("start_ads")
		GlobalAds.banner_start = true


func _on_Terms_Of_Use_toggled(button_pressed):
	_on_checkbox_toggled()


func _on_Privacy_Policy_toggled(button_pressed):
	_on_checkbox_toggled()

func _on_eea_check_toggled(toggled_on):
	if toggled_on:
		tfua_checked = true
	else:
		tfua_checked = false
