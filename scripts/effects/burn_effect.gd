class_name BurnEffect
extends StatusEffect

@export var damage_per_second: float = 5.0
@export var tick_rate: float = 1.0
var time_since_last_tick: float = 0.0

func _init(p_duration: float = 3.0, p_damage: float = 5.0):
	super(p_duration)
	damage_per_second = p_damage
	effect_color = Color(1.0, 1.0, 0.0) # Yellow

func on_tick(target: Node2D, delta: float):
	time_since_last_tick += delta
	if time_since_last_tick >= tick_rate:
		time_since_last_tick -= tick_rate
		var health = target.get_node_or_null("HealthComponent")
		if health:
			health.take_damage(damage_per_second * tick_rate)
