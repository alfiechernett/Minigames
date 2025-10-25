extends Area3D

@export var ClicksToPop : int = 3
@export var SizeIncrease : float = 0.2
@export var ScoreToGive : float = 1

func _on_input_event(camera, event, position, normal, shape_idx):
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed : 
		scale += Vector3.ONE * SizeIncrease
		ClicksToPop -= 1
		
		if ClicksToPop == 0 :
			get_node("/root/Node3D").IncreaseScore(ScoreToGive)
			queue_free()
