extends Node3D

var Score : float = 0
@export var ScoreText : Label

func IncreaseScore (ScoreIncrease):
	Score += ScoreIncrease
	ScoreText.text = str("Score: ", Score)
	print (Score)


func _on_menu_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Menu/Menu.tscn")
