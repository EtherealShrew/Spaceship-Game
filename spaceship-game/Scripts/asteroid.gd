extends RigidBody2D
class_name Asteroid
@export var max_speed: float
@export var health_component: HealthComponent
@export var max_health: float
enum AsteroidSize {SMALL, LARGE, GIANT}
@export var child_variants: Array[PackedScene] = []  # empty by default
@export var child_count: int = 3
@export var size: AsteroidSize



func _ready() -> void:
	health_component.set_max_health(max_health)


func explode() -> void:
	match  size:
		AsteroidSize.SMALL:
			spawn_particles()
			queue_free()
		AsteroidSize.LARGE:
			spawn_asteroids()
			queue_free()
		AsteroidSize.GIANT:
			queue_free()
			
func spawn_asteroids() -> void:
	for i in child_count:
		var variant = child_variants[randi() % child_variants.size()]
		var instance = variant.instantiate()
		get_tree().current_scene.add_child(instance)
		instance.global_position = Vector2(global_position.x + randi_range(-50,50), global_position.y + randi_range(-50,50))
		var angle = deg_to_rad(randi_range(0, 359))
		var dir = Vector2.RIGHT.rotated(angle)
		instance.apply_central_impulse(dir * 100)
		instance.linear_velocity = linear_velocity * 0.5 + dir * 100
		
func spawn_particles() -> void:
	pass
	
func _integrate_forces(state) -> void:
	var current_velocity = state.linear_velocity
	if current_velocity.length() > max_speed:
		# Slow the object down to exactly max_speed
		state.linear_velocity = current_velocity.normalized() * max_speed


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()
	
	
func _on_health_component_health_depleted() -> void:
	explode()
	print("exploded!")


func _on_health_component_health_changed(diff: float) -> void:
	pass
