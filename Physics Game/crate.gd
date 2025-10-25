extends RigidBody2D

@export var GravityOn : bool = true

func _ready():
	if gravity_scale == 0:
		GravityOn = false

func _input(event):
	if Input.is_action_just_pressed("Toggle_Gravity") and GravityOn == false:
		print("turn grav on")
		gravity_scale = 0.5
		GravityOn = true
	elif Input.is_action_just_pressed("Toggle_Gravity") and GravityOn == true :
		print("turn grav off")
		gravity_scale = 0
		GravityOn = false
