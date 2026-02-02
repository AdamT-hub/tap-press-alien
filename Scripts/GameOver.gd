extends TextureRect


func _ready():
	if GlobalAds.times_played == 3:
		if GlobalAds._interstitial_ad:
			GlobalAds._interstitial_ad.show()
	GlobalAds.ad_view.show()
