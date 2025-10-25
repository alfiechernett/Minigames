extends Node2D

var star_scene = preload("res://StarSystem/star.tscn")
@export var star_amount : int = 100

func _ready():
	for i in star_amount : 
		var star = star_scene.instantiate()
		add_child(star)
		star.position.x = randi_range(-600,600)
		star.position.y = randi_range(-300,300)
		
		var star_size : float = randi_range(0.5,2)
		star.scale.x = star_size
		star.scale.y = star_size


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Menu/Menu.tscn")
