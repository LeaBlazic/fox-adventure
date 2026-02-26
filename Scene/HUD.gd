extends CanvasLayer   # ali Control, kar imaš

@onready var score_label: Label = $ScoreLabel
@onready var high_score_label: Label = $HighScoreLabel
@onready var start_label: Label = $StartLabel

func update_score(score: int):
	score_label.text = "SCORE: " + str(score)

func update_high_score(high_score: int):
	high_score_label.text = "HIGH SCORE: " + str(high_score)
