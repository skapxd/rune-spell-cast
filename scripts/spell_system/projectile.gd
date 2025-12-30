class_name Projectile
extends Area2D

@export var speed: float = 400.0
@export var damage: float = 10.0
@export var life_time: float = 5.0
@export var effect: StatusEffect = null
@export var knockback_force: float = 0.0
@export var element: String = ""

var direction: Vector2 = Vector2.RIGHT
var caster: Node2D = null

func _ready():
	body_entered.connect(_on_body_entered)
	var timer = get_tree().create_timer(life_time)
	timer.timeout.connect(queue_free)

func _physics_process(delta):
	position += direction * speed * delta

func _on_body_entered(body: Node2D):
	if body == caster:
		return
		
	if body.has_node("HealthComponent"):
		var health = body.get_node("HealthComponent")
		health.take_damage(damage)
	
	if body.has_node("StatusManager"):
		var status_manager = body.get_node("StatusManager")
		if effect:
			status_manager.apply_effect(effect, body)
		
		if element != "":
			status_manager.handle_reaction(element, body)
		
	if body is Entity and knockback_force > 0:
		body.take_knockback(direction * knockback_force)
		
	on_impact(body)

func on_impact(body: Node2D):
	# Default behavior: destroy projectile
	queue_free()
