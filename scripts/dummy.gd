extends Entity

func _physics_process(delta):
	# Damping for knockback
	velocity = velocity.move_toward(Vector2.ZERO, 500 * delta)
	move_and_slide()
