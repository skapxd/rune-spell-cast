class_name HealthComponent
extends Node

@export var max_health: float = 100.0
var current_health: float

func _ready():
	current_health = max_health

func take_damage(amount: float):
	current_health -= amount
	print(get_parent().name + " took " + str(amount) + " damage. HP: " + str(current_health))
	if current_health <= 0:
		die()

func heal(amount: float):
	current_health = min(current_health + amount, max_health)
	print(get_parent().name + " healed " + str(amount) + ". HP: " + str(current_health))

func die():
	print(get_parent().name + " died!")
	# For prototype, maybe just queue_free or reset?
	# get_parent().queue_free()
