class_name SnareEffect
extends StatusEffect

func _init(p_duration: float = 2.0):
	super(p_duration)

func on_apply(target: Node2D):
	if target.has_method("apply_speed_modifier"):
		target.apply_speed_modifier(0.0)

func on_remove(target: Node2D):
	if target.has_method("remove_speed_modifier"):
		target.remove_speed_modifier(0.0)
