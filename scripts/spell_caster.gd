extends Node2D

@export var player: Entity

# Spell scene paths (placeholders for now, will create simple scenes)
const PROJECTILE_SCENE = preload("res://scenes/spells/projectile_generic.tscn")
const WALL_SCENE = preload("res://scenes/spells/stone_wall.tscn")
const HOLE_SCENE = preload("res://scenes/spells/earth_hole.tscn")

var is_vector_casting: bool = false
var vector_start_pos: Vector2

func _unhandled_input(event):
	if event.is_action_pressed("spell_1"): cast_fireball()
	elif event.is_action_pressed("spell_2"): cast_windball()
	elif event.is_action_pressed("spell_3"): cast_waterball()
	elif event.is_action_pressed("spell_4"): start_vector_cast()
	elif event.is_action_released("spell_4"): end_vector_cast()
	elif event.is_action_pressed("spell_5"): cast_earth_hole()
	elif event.is_action_pressed("spell_6"): cast_life_bloom()

func cast_projectile(color: Color, speed: float, effect: StatusEffect = null, knockback: float = 0.0, element: String = ""):
	var proj = PROJECTILE_SCENE.instantiate()
	get_tree().root.add_child(proj)
	proj.global_position = player.global_position
	proj.caster = player
	proj.direction = (get_global_mouse_position() - player.global_position).normalized()
	proj.speed = speed
	proj.effect = effect
	proj.knockback_force = knockback
	proj.element = element
	proj.modulate = color

func cast_fireball():
	cast_projectile(Color.RED, 300.0, BurnEffect.new(3.0, 5.0), 0.0, "Fire")

func cast_windball():
	cast_projectile(Color.WHITE, 600.0, null, 400.0, "Wind")

func cast_waterball():
	cast_projectile(Color.BLUE, 200.0, SlowEffect.new(4.0, 0.4), 0.0, "Water")

func start_vector_cast():
	is_vector_casting = true
	vector_start_pos = get_global_mouse_position()

func end_vector_cast():
	if not is_vector_casting: return
	is_vector_casting = false
	var end_pos = get_global_mouse_position()
	spawn_wall(vector_start_pos, end_pos)

func spawn_wall(start: Vector2, end: Vector2):
	var wall = WALL_SCENE.instantiate()
	get_tree().root.add_child(wall)
	wall.setup(start, end)

func cast_earth_hole():
	var hole = HOLE_SCENE.instantiate()
	get_tree().root.add_child(hole)
	hole.global_position = get_global_mouse_position()

func cast_life_bloom():
	var health = player.get_node("HealthComponent")
	if health:
		health.heal(20.0)
		print("Life Bloom cast on self")
