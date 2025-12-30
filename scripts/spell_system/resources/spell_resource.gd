class_name SpellResource
extends Resource

@export_group("Visuals")
@export var spell_name: String = "New Spell"
@export var icon: Texture2D
@export var color: Color = Color.WHITE

@export_group("Stats")
@export var cooldown: float = 0.5
@export var damage: float = 0.0
@export var healing: float = 0.0
@export var element: String = ""

enum CastType { PROJECTILE, INSTANT, VECTOR, GROUND }
@export var cast_type: CastType = CastType.PROJECTILE

@export_group("Projectile Settings")
@export var projectile_speed: float = 400.0
@export var projectile_scene: PackedScene
@export var knockback_force: float = 0.0

@export_group("Spawn Settings")
@export var spawn_scene: PackedScene # For Walls, Holes, etc.
@export var spawn_duration: float = 5.0 # How long the wall/hole lasts

@export_group("Effects")
@export var status_effect: StatusEffect

# For future expansion (mana cost, etc.)
func get_description() -> String:
	return "A spell."
