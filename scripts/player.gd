extends Entity

func _physics_process(delta):
	var direction = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = direction * get_current_speed()
	move_and_slide()

func _input(event):
	if event is InputEventMouseButton and event.pressed:
		# We'll handle spell casting in a separate Caster component or here
		pass
