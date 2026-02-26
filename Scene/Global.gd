# Global.gd
extends Node

var high_score: int = 0
var last_high_score: int = 0

# Shrani high score
func save_high_score():
	var file = FileAccess.open("user://highscore.save", FileAccess.WRITE)
	file.store_32(high_score)

# Naloži high score
func load_high_score():
	if FileAccess.file_exists("user://highscore.save"):
		var file = FileAccess.open("user://highscore.save", FileAccess.READ)
		high_score = file.get_32()
		last_high_score = high_score
