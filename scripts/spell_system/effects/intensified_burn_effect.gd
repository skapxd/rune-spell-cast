class_name IntensifiedBurnEffect
extends BurnEffect

func _init(p_duration: float = 3.0, p_damage: float = 10.0): # Double damage default
	super(p_duration, p_damage)
	effect_color = Color(1.0, 0.0, 0.0) # Pure Red

func on_apply(target: Node2D):
	print("Burn Intensified on " + target.name + "!")
