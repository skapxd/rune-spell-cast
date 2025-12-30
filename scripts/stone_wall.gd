extends StaticBody2D

@export var duration: float = 5.0

func setup(start: Vector2, end: Vector2):
	var center = (start + end) / 2.0
	var length = start.distance_to(end)
	var angle = (end - start).angle()
	
	global_position = center
	rotation = angle
	
	var shape = $CollisionShape2D.shape as RectangleShape2D
	shape.size = Vector2(length, 20.0)
	
	$Sprite2D.scale = Vector2(length / 128.0, 20.0 / 128.0)
	
	# Logic to push entities out
	check_and_push_entities()
	
	var timer = get_tree().create_timer(duration)
	timer.timeout.connect(queue_free)

func check_and_push_entities():
	# Use an Area2D for overlap check
	await get_tree().physics_frame # Wait for physics state
	var overlap_area = $OverlapArea
	var bodies = overlap_area.get_overlapping_bodies()
	for body in bodies:
		if body is CharacterBody2D and body != self:
			push_body_out(body)

func push_body_out(body: CharacterBody2D):
	var wall_to_body = body.global_position - global_position
	# Rotate vector to local space to find shortest exit
	var local_vec = wall_to_body.rotated(-rotation)
	var shape = $CollisionShape2D.shape as RectangleShape2D
	var half_size = shape.size / 2.0
	
	# For simplicity, push along the Y axis of the wall (width)
	if local_vec.y > 0:
		local_vec.y = half_size.y + 15.0
	else:
		local_vec.y = -half_size.y - 15.0
	
	body.global_position = global_position + local_vec.rotated(rotation)
