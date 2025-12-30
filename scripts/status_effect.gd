class_name StatusEffect
extends Resource

@export var duration: float = 0.0
@export var effect_color: Color = Color.WHITE

var time_remaining: float = 0.0
var is_finished: bool = false

func _init(p_duration: float = 0.0):
	duration = p_duration
	time_remaining = p_duration

func on_apply(target: Node2D):
	pass

func on_tick(target: Node2D, delta: float):
	pass

func on_remove(target: Node2D):
	pass
