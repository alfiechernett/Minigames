extends Node3D

func _on_menu_pressed() -> void:
	get_tree().change_scene_to_file("res://Menu/Menu.tscn")
