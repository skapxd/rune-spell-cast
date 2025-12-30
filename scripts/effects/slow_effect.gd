class_name SlowEffect
extends StatusEffect

@export var speed_multiplier: float = 0.5

func _init(p_duration: float = 2.0, p_multiplier: float = 0.5):
	super(p_duration)
	speed_multiplier = p_multiplier
	effect_color = Color(0.0, 0.5, 1.0) # Blue

func on_apply(target: Node2D):
	if target.has_method("apply_speed_modifier"):
		target.apply_speed_modifier(speed_multiplier)

func on_remove(target: Node2D):
	if target.has_method("remove_speed_modifier"):
		target.remove_speed_modifier(speed_multiplier)
