class_name Entity
extends CharacterBody2D

@export var base_speed: float = 200.0
var speed_modifiers: Array[float] = []

func _ready():
	# Ensure they have the necessary components if not added via editor
	if not has_node("StatusManager"):
		add_child(StatusManager.new())
	if not has_node("HealthComponent"):
		add_child(HealthComponent.new())

func get_current_speed() -> float:
	var multiplier = 1.0
	for mod in speed_modifiers:
		multiplier *= mod
	return base_speed * multiplier

func apply_speed_modifier(mod: float):
	speed_modifiers.append(mod)

func remove_speed_modifier(mod: float):
	speed_modifiers.erase(mod)

func take_knockback(force: Vector2):
	velocity += force
	# We don't move immediately here, move_and_slide handles it in process
