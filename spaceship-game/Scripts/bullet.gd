extends Node2D
var spawn_position: Vector2
@export var SPEED: int
@onready var bullet_collision: CollisionShape2D = $CollisionArea/BulletCollision
@onready var collision_area: Area2D = $CollisionArea
var collided_bodies: Array
var collision_position: Vector2
@export var PUSH_FORCE: float
@export var DAMAGE: float
@onready var bullet_sprite: Sprite2D = $BulletSprite

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func _init() -> void:
	global_position = spawn_position
	
	
func _physics_process(delta: float) -> void:
	position += (transform.y * -1) * SPEED
	


func _process(delta: float) -> void:
	for i in collided_bodies:
		var target_health_comp: HealthComponent	= i.get_node_or_null("HealthComponent")
		if target_health_comp:
			target_health_comp.set_health(target_health_comp.get_health() - DAMAGE)
		if i is RigidBody2D and i.is_in_group("pushable"):
			bullet_sprite.hide()
			var direction: Vector2= (i.global_position-collision_position).normalized()
			i.apply_central_impulse(direction * PUSH_FORCE)
			queue_free()


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()



func _on_collision_area_body_entered(body: Node2D) -> void:
	print(body)
	var target_health_comp: HealthComponent	= body.get_node_or_null("HealthComponent")
	if target_health_comp:
			target_health_comp.set_health(target_health_comp.get_health() - DAMAGE)
	if body is RigidBody2D and body.is_in_group("pushable"):
		bullet_sprite.hide()
		var direction: Vector2= (body.global_position-collision_position).normalized()
		body.apply_central_impulse(direction * PUSH_FORCE)
		queue_free()

func _on_collision_area_body_exited(body: Node2D) -> void:
	while collided_bodies.has(body):
		collided_bodies.erase(body)
	
