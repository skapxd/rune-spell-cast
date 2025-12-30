class_name StatusManager
extends Node

var active_effects: Array[StatusEffect] = []
var default_color: Color = Color.WHITE
var sprite: Sprite2D

func _ready():
	var parent = get_parent()
	if parent.has_node("Sprite2D"):
		sprite = parent.get_node("Sprite2D")
		default_color = sprite.modulate

func apply_effect(effect: StatusEffect, target: Node2D):
	# duplicate effect to ensure unique instance logic (like timers)
	var new_effect = effect.duplicate()
	new_effect.on_apply(target)
	if new_effect.duration > 0:
		active_effects.append(new_effect)
		update_visuals()
	else:
		# Instant effect
		new_effect.on_remove(target)

func handle_reaction(incoming_element: String, target: Node2D):
	if incoming_element == "Wind":
		# Check for Wet (SlowEffect)
		for i in range(active_effects.size()):
			if active_effects[i] is SlowEffect:
				# Combo Found: Wet + Wind = Frozen
				print("COMBO: Wet + Wind -> Frozen!")
				
				# Remove Wet
				var wet_effect = active_effects[i]
				wet_effect.on_remove(target)
				active_effects.remove_at(i)
				
				# Apply Frozen
				apply_effect(FrozenEffect.new(3.0), target)
				return
			
			elif active_effects[i] is BurnEffect and not (active_effects[i] is IntensifiedBurnEffect):
				# Combo Found: Burn + Wind = Intensified Burn
				print("COMBO: Burn + Wind -> Inferno!")
				
				# Remove old Burn
				var burn_effect = active_effects[i]
				# We might want to keep remaining duration or reset it. Let's reset for now.
				burn_effect.on_remove(target)
				active_effects.remove_at(i)
				
				# Apply Intensified Burn (Higher damage)
				apply_effect(IntensifiedBurnEffect.new(4.0, 15.0), target)
				return

func update_visuals():
	if not sprite: return
	
	if active_effects.is_empty():
		sprite.modulate = default_color
		return

	# Simple logic: The last added effect with a valid color (not WHITE) dictates the color
	var final_color = default_color
	for effect in active_effects:
		if effect.effect_color != Color.WHITE:
			final_color = effect.effect_color
	
	sprite.modulate = final_color

func _process(delta):
	var target = get_parent() as Node2D
	if not target:
		return
		
	for i in range(active_effects.size() - 1, -1, -1):
		var effect = active_effects[i]
		effect.on_tick(target, delta)
		effect.time_remaining -= delta
		
		if effect.time_remaining <= 0:
			effect.on_remove(target)
			active_effects.remove_at(i)
			update_visuals()
