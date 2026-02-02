# Tap! Press! Alien!
#### Video Demo:  <https://youtube.com/shorts/yUKVLxOfViI?feature=share>
### (This is an academic README.md)
## Introduction:
My project is a game I made with the Godot Game Engine for Android using the GDScript language. It's an arcade-style game where you, the alien, must tap and press your way, flying, to avoid obstacles and travel through different worlds. While avoiding obstacles, you earn 1 point for each obstacle passed, and you may try your best to beat your high score. It also contains non-personalized, regional, functional test ads with the use of a Godot plugin and Google Admob. In it, you have main menu, settings, game, and game over scenes (main phases of an app).
External Sources: Official Godot Documentation, Godot Admob Plugin Documentation, Youtube, Kenney.nl (for most assets), Google Fonts (the other assets, fonts),

## Alien.gd:
This script adds the required functionality for the alien to fly. It makes sure the alien is first at an idle animation and when someone touches the screen, then the on_touch function runs. The on_touch function makes sure the game is in play mode and if it is, it will play the "Fly" animation, apply impulse to the alien, play a fly sound, and start a timer for later use. When the timer runs out, it sends a signal that will bring the alien back to an idle animation.

## Obstacle.gd:
This script adds the required functionality for the obstacles to work in the game. It first makes sure in the _process(delta) function if the game is in play mode and if it is, it changes the obstacle's position based on the velocity and delta. This main function also checks if the obstacle passed the screen and deletes it if it did. The script also contains the _on_Area2D_body_entered function, called when a signal is received for a body entering in a obstacle's area, and checks that if the body entered has the name of "Alien", the die function occurs in the scene. The _on_Point_body_entered function checks if a body entered the Point area, and if that body has the name of "Alien", the pointage function occurs in the scene.

## Game.gd:
This script makes the main game scene function. It starts by setting background_list to a list of dictionaries containing different backgrounds for two slides (used to show the background). There is then a background_switch function for the background to change over time based on the background_list, looping over the list's backgrounds. Note that there is later an if statement to check if the background is a castle, and if it is, it will set the current background to a desert background and remove the first background from the list, not repeating the second step. If it is not this special case however, it will just set the background to the next background. The die function proceeds, setting the Highscore script's points to the points in the game, applying negative impulse to the alien, stopping the background, setting the game's mode to LOST, starting a timer for redirecting to the game over screen, playing a hit sound, and adding the GlobalAds script's times_played by 1. The pointage function increases the points by 1, sets the score to those points and plays a score sound, and plays a portal sound + runs the background_switch function if the points are a multiple of 5. The last function redirects the user to the game over scene when the timer has timed out.

## Generator.gd:
This script handles obstacle generation. It starts by randomizing the number generator every play. It then is connected to a consistent timer which when run out sends a signal and runs a function in the script. This function creates a new obstacle and sets it at a random vertical position within a range, making it a child of the scene in technical terms.

## Button.gd:
This script handles the Play button functionality in the main menu. When the button receives a signal that it is pressed, it runs a function where the GlobalAds script receives a signal to hide a banner ad, it waits for the scene to create a new 2 second timer and timeout, and it then redirects the user to the game scene.

## Settings.gd:
This script handles the Settings button functionality in the main menu. When the button receives a signal that it is pressed, it redirects the user to the settings scene.

## BackButton.gd:
This script handles the Back button functionality in the settings. When the button receives a signal that it is pressed, it redirects the user to the main menu scene.

## highscoremainmenu.gd:
This script handles the highscore label in the main menu. It checks if the highscore wasn't loaded, and if it wasn't, it will load the highscore from memory (with Highscorenumber.gd's help) and update a variable to know it was loaded. It then sets the text to the highscore.

## Highscorenumber.gd:
This script handles the actual highscore tracking. It's first function updates the highscore if there are higher points found. The second function loads the highscore from memory, saved in a specific path. The last function saves the highscore by loading the path, setting a new value in memory, and saving the changes.

## Planet01.gd:
This script handles two sprites in the main menu. When a signal is received that the Play button is pressed, one planet sprite turns invisible, the other turns visible, and a sound plays (like an animation).

## Popup.gd:
This script handles a TOS and PP popup + regional parameter. At the start, it tries to successfully load user data and if it can it proceeds to check if it should show a popup through a function and if it should show it will show the popup. If it can't, for the first condition it will save new player data and show the popup; for the second condition it will send a signal to start ads, if they haven't been started, including a banner ad. The should_show_popup function loads user data and checks from memory if popup_shown_exists is found, in which it will return false. It will return true if the condition doesn't exist or if the user data file doesn't exist. The mark_popup_as_shown function saves that the popup was shown into memory. The _on_checkbox_toggled function will check if the TOS and PP were agreed to and set the Continue button as disabled until they are agreed to. The _on_Continue_pressed function, ran by a pressed signal, marks the popup as shown and hides it, checks if the tfua box was checked and sets tfua_was_checked to true and tells GlobalAds to emit a signal that it was checked. If it wasn't checked, GlobalAds will emit the same signal but will set its tfua_was_checked to false. The function finishes by emitting a signal to start ads and sets banner_start to true. The next two functions occur when signals are received that the TOS and PP were toggled and they both run the on_checkbox_toggled function. The last function occurs when a signal is received that the EEA toggle (regional parameter) was toggled. If the toggle was toggled_on, it will set tfua_checked to true but if it wasn't, it will set tfua_checked to false.

## LinkButton.gd AND LinkButton2.gd:
They are scripts which handle the two link buttons of TOS and PP. Both of them run a _on_LinkButton(2 for the second one)_pressed function which runs when a signal is received that they have been pressed, and uses the phone's shell to open a url to either the TOS or PP.

## GameOver.gd:
This script handles ads in the game over screen. It first checks if the times the user played were equal to 3 and it then proceeds to check if the interstital ad prepared by the GlobalAds script is ready. If it is, it will show the ad and proceed to show a banner ad.

## HighScoreNumberScript.gd:
This script handles the high score label in the game over screen. It first runs the highscore_update function from the Highscorenumber script and then sets the label to the highscore. It then saves the new highscore (with highscore_save) if Highscorenumber script's points is equal to the highscore (to save a highscore once it has been achieved).

## Currentscorenumber.gd:
This script handles the current score label in the game over screen. It only sets the label to the points earned in the game.

## Homebutton.gd:
This script handles the Home button in the game over screen. When it receives a signal that the button was pressed, it changes the scene to the main menu.

## GlobalAds.gd:
### (Definition - TFUA: Tag for Under Age of Consent)
This script handles ads in my game. First, it connects different signals to different functions, it connects a function to the callback of when an interstital ad is loaded, and it connects the renewal_interstital function for when the intersitial ad is closed. The tfua_function will check if tfua_was_checked and if it was it will set the TFUA tag to true and make requests include that tag. If the TFUA wasn't checked, it will still set a specific child-directed ads tag to true and make requests include that tag. The show_interstitial function will check if the interstitial ad exists through the _interstital_ad variable, and will show it if it does. The renewal_interstitial function will set times_played to 0, destroy the interstitial ad and set its variable to null, and run the on_load_interstitial_pressed function. The hide_banner_ad function only hides the banner ad. The _start_banner_ad function will check if the ads weren't yet initialized, and if they weren't it will initialize them, set ads_initialized to true, and run the start_ad_second function. The start_ad_second function runs the create_ad_view and load_ad_view functions to create, load, and show the banner ad, and runs the on_load_interstitial_pressed function for last, to initialize the interstitial ad. The create_ad_view function checks if there already is an adview and destroys it if it exists. It then sets a special unit_id for the ad and creates a new banner ad with the correct parameters, including the unit_id. The load_ad_view function checks if the banner ad doesn't exist through the ad_view variable, and it creates a new one if it doesn't. It then creates a new ad request and attatches that to the ad_request variable, in which it loads an ad with that ad request, and finally shows the banner ad. The destroy_ad_view function checks if a banner_ad exists through the ad_view variable and destroys the banner ad, setting ad_view to null. The on_load_interstitial_pressed function checks if the interstitial ad already exists through the _interstital_ad variable and if it does, it will destroy the ad and set _interstital_ad to null. It then proceeds to set unit_id to a special id for an interstitial ad and creates and loads a new one with the unit_id and other parameters. The on_interstital_ad_loaded function takes in an interstitial_ad for use, and returns nothing. It sets the _interstitial_ad variable equal to the ad and sets the ad's callback to a callback of type: Full Screen Content Callback (In other words, a callback for full screen ads).

## Design Choices:
I did debate on what character I was going to use mainly for my game. I found the alien and thought it really fit my game's idea. I also debated on what gameplay mechanics I wanted for my game. I thought of a classic platformer as an option, but thought this type of tappy-arcade game would be fun to make. I lastly debated on what my main menu's design would look like. I chose to add the two aliens and planet animation to my main menu as they make my main menu dynamic and interesting.
