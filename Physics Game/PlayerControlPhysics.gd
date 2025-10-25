extends RigidBody2D

var move_force : float = 90
var GravityOn = true

func _physics_process(delta) :
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) :
		var direction = global_position.direction_to(get_global_mouse_position())
		apply_impulse(direction * move_force)

func _input(event):
	if Input.is_action_just_pressed("Toggle_Gravity") and GravityOn == false:
		print("turn grav on")
		gravity_scale = 0.5
		GravityOn = true
	elif Input.is_action_just_pressed("Toggle_Gravity") and GravityOn == true :
		print("turn grav off")
		gravity_scale = 0
		GravityOn = false
	
