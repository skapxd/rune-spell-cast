extends Area2D

@export var duration: float = 4.0
@export var snare_duration: float = 2.0

func _ready():
	body_entered.connect(_on_body_entered)
	var timer = get_tree().create_timer(duration)
	timer.timeout.connect(queue_free)

func _on_body_entered(body: Node2D):
	if body.has_node("StatusManager"):
		var status_manager = body.get_node("StatusManager")
		status_manager.apply_effect(SnareEffect.new(snare_duration), body)
		print("Snared: " + body.name)
