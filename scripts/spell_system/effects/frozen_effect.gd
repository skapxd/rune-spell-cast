class_name FrozenEffect
extends StatusEffect

func _init(p_duration: float = 3.0):
	super(p_duration)
	effect_color = Color(0.0, 1.0, 1.0) # Cyan

func on_apply(target: Node2D):
	if target.has_method("apply_speed_modifier"):
		target.apply_speed_modifier(0.0)
		print(target.name + " is Frozen!")

func on_remove(target: Node2D):
	if target.has_method("remove_speed_modifier"):
		target.remove_speed_modifier(0.0)
		print(target.name + " thawed out.")
