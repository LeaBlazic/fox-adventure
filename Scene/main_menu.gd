# Main_menu.gd
extends Control

@onready var main_buttons: VBoxContainer = $mainButtons
@onready var options: Panel = $options
@onready var high_score_label: Label = $mainButtons/HighScoreLabel
@onready var prev_high_score_label: Label = $PrevHighScoreLabel

func _ready():
	main_buttons.visible = true
	options.visible = false
	
	Global.load_high_score()

	if high_score_label:
		high_score_label.text = "High score: " + str(Global.high_score / 10)
	else:
		push_warning("HighScoreLabel NOT FOUND")

	if prev_high_score_label:
		prev_high_score_label.text = "Prev High Score: " + str(Global.last_high_score / 10)

func _on_start_pressed():
	get_tree().change_scene_to_file("res://Scene/main.tscn")

func _on_settings_pressed():
	main_buttons.visible = false
	options.visible = true

func _on_back_options_pressed():
	main_buttons.visible = true
	options.visible = false

func _on_exit_pressed():
	get_tree().quit()
