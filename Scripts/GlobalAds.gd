extends Node

#used for child-directed ads
var request_configuration := RequestConfiguration.new()

static var ad_view : AdView
var _interstitial_ad : InterstitialAd
#These are the callbacks for the interstitial ad
var interstitial_ad_load_callback := InterstitialAdLoadCallback.new()
var _full_screen_content_callback := FullScreenContentCallback.new()
#This is something important which is being used in the Popup script
var banner_start = false

signal start_ads
signal hide_banner
signal tfua_checked

var tfua_was_checked = false

var ads_initialized = false
#This is so I can show my interstitial ad from the Game script
 

var times_played = 0

# Called when the node enters the scene tree for the first time.
func _ready():
	#made for child-directed and tfua ads
	connect("tfua_checked", tfua_function)
	#These two connections are needed to connect the signals in this script to functions in this script
	connect("start_ads", _start_banner_ad)
	connect("hide_banner", hide_banner_ad)
	
	#Functions the interstitial callback will call for depending on the outcome
	interstitial_ad_load_callback.on_ad_loaded = on_interstitial_ad_loaded
	#This is to hide the ad when the play button is pressed
	#VERY IMPORTANT, this line will renew the interstitial and reset times_played back to 0
	_full_screen_content_callback.on_ad_dismissed_full_screen_content = func() -> void:
		renewal_interstitial()
			
func tfua_function():
	if tfua_was_checked:
		request_configuration.tag_for_under_age_of_consent = RequestConfiguration.TagForUnderAgeOfConsent.TRUE
		MobileAds.set_request_configuration(request_configuration)
	else:
		request_configuration.tag_for_child_directed_treatment = RequestConfiguration.TagForChildDirectedTreatment.TRUE
		MobileAds.set_request_configuration(request_configuration)

func show_interstitial():
	if _interstitial_ad:
		_interstitial_ad.show()

func renewal_interstitial():
	times_played = 0
	_interstitial_ad.destroy()
	_interstitial_ad = null
	on_load_interstitial_pressed()

func hide_banner_ad():
	ad_view.hide()

func _start_banner_ad():
	if not ads_initialized:
		MobileAds.initialize()
		ads_initialized = true
	start_ad_second()
	
func start_ad_second():
	create_ad_view()
	load_ad_view()
	#This part to initialize the interstitial
	on_load_interstitial_pressed()
func create_ad_view() -> void:
	if ad_view:
		destroy_ad_view()
	
	var unit_id : String
	if OS.get_name() == "Android":
		unit_id = "ca-app-pub-3940256099942544/6300978111"
	ad_view = AdView.new(unit_id, AdSize.BANNER, AdPosition.Values.BOTTOM)
func load_ad_view():
	if ad_view == null:
		create_ad_view()
	var ad_request := AdRequest.new()
	ad_view.load_ad(ad_request)
	ad_view.show()
func destroy_ad_view():
	if ad_view:
		ad_view.destroy()
		ad_view = null

#This part will be for the interstitial ads
func on_load_interstitial_pressed():
	if _interstitial_ad:
		_interstitial_ad.destroy()
		_interstitial_ad = null
		
	var unit_id : String
	if OS.get_name() == "Android":
		unit_id = "ca-app-pub-3940256099942544/1033173712"
	InterstitialAdLoader.new().load(unit_id, AdRequest.new(), interstitial_ad_load_callback)

#Interstitial Callback Outcome
func on_interstitial_ad_loaded(interstitial_ad : InterstitialAd) -> void:
	_interstitial_ad = interstitial_ad
	_interstitial_ad.full_screen_content_callback = _full_screen_content_callback
