class_name SpellCaster
extends Node2D

@export var player: Node2D
@export var spell_slots: Array[SpellResource] = []

@export var input_mapping: Dictionary = {
	"spell_1": 0, "spell_2": 1, "spell_3": 2, 
	"spell_4": 3, "spell_5": 4, "spell_6": 5
}

var cooldowns: Dictionary = {}
var is_vector_casting: bool = false
var vector_start_pos: Vector2
var active_vector_spell_idx: int = -1

func _process(delta):
	for spell in cooldowns.keys():
		cooldowns[spell] -= delta
		if cooldowns[spell] <= 0:
			cooldowns.erase(spell)

func _unhandled_input(event):
	# Check for input press
	for action in input_mapping.keys():
		if event.is_action_pressed(action):
			var idx = input_mapping[action]
			if idx < spell_slots.size() and spell_slots[idx] != null:
				handle_spell_input(idx)
				return
		# Check for input release if vector casting
		elif is_vector_casting and event.is_action_released(action):
			var idx = input_mapping[action]
			if idx == active_vector_spell_idx:
				finish_vector_cast()
				return

func handle_spell_input(idx: int):
	var spell = spell_slots[idx]
	if cooldowns.has(spell):
		print("Spell on cooldown!")
		return

	match spell.cast_type:
		SpellResource.CastType.PROJECTILE:
			cast_projectile(spell)
			start_cooldown(spell)
		SpellResource.CastType.INSTANT:
			cast_instant(spell)
			start_cooldown(spell)
		SpellResource.CastType.GROUND:
			cast_ground(spell)
			start_cooldown(spell)
		SpellResource.CastType.VECTOR:
			# Vector cast starts on press, ends on release/second click
			# For this demo, we assume "Press Key -> Start Vector -> Click/Release to finish"
			# Or "Press Key to start dragging"? 
			# The original TODO said: "Press-Click-Drag-Release".
			# Let's simplify: Press Key sets "ready to cast", Click starts drag. 
			# BUT for simplicity/portability, let's map it to the Key press itself if possible 
			# or just start the vector logic immediately at mouse pos.
			start_vector_cast(idx)

func start_cooldown(spell: SpellResource):
	if spell.cooldown > 0:
		cooldowns[spell] = spell.cooldown

func cast_projectile(spell: SpellResource):
	if not spell.projectile_scene: return
	var proj = spell.projectile_scene.instantiate()
	get_tree().root.add_child(proj)
	
	proj.global_position = player.global_position
	if "caster" in proj: proj.caster = player
	if "direction" in proj: proj.direction = (get_global_mouse_position() - player.global_position).normalized()
	if "speed" in proj: proj.speed = spell.projectile_speed
	if "damage" in proj: proj.damage = spell.damage
	if "effect" in proj: proj.effect = spell.status_effect
	if "knockback_force" in proj: proj.knockback_force = spell.knockback_force
	if "element" in proj: proj.element = spell.element
	proj.modulate = spell.color

func cast_instant(spell: SpellResource):
	if spell.healing > 0 and player.has_node("HealthComponent"):
		player.get_node("HealthComponent").heal(spell.healing)

func cast_ground(spell: SpellResource):
	if not spell.spawn_scene: return
	var obj = spell.spawn_scene.instantiate()
	get_tree().root.add_child(obj)
	obj.global_position = get_global_mouse_position()
	# Apply specific duration if script supports it
	if "duration" in obj: obj.duration = spell.spawn_duration

func start_vector_cast(idx: int):
	is_vector_casting = true
	vector_start_pos = get_global_mouse_position()
	active_vector_spell_idx = idx

func finish_vector_cast():
	if not is_vector_casting or active_vector_spell_idx == -1: return
	is_vector_casting = false
	
	var spell = spell_slots[active_vector_spell_idx]
	var end_pos = get_global_mouse_position()
	
	if spell.spawn_scene:
		var wall = spell.spawn_scene.instantiate()
		get_tree().root.add_child(wall)
		if wall.has_method("setup"):
			wall.setup(vector_start_pos, end_pos)
			if "duration" in wall: wall.duration = spell.spawn_duration
	
	start_cooldown(spell)
	active_vector_spell_idx = -1
