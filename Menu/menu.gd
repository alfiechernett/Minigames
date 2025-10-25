extends Control



func _on_balloon_popper_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Balloon Popper/BalloonPopper.tscn")


func _on_physics_game_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Physics Game/Physics Game.tscn")


func _on_ski_course_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Ski Course/ski_course.tscn")


func _on_star_system_button_pressed() -> void:
	get_tree().change_scene_to_file("res://StarSystem/star_system.tscn")


func _on_quit_button_pressed() -> void:
	get_tree().quit()
