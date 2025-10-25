extends Node2D

var crate_scene = preload("res://Physics Game/crate.tscn")

func _input(event):
	if Input.is_action_just_pressed("Spawn_crate") :
		var crate = crate_scene.instantiate()
		add_child(crate)
		crate.position = get_global_mouse_position()
		if get_node("Crate2").gravity_scale == 0:
			crate.gravity_scale = 0 
			crate.GravityOn = false
