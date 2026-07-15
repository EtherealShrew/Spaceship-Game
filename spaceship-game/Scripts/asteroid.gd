extends RigidBody2D
class_name Asteroid
@export var max_speed: float
@export var health_component: HealthComponent
@export var max_health: float


func _ready() -> void:
	health_component.set_max_health(max_health)


func _integrate_forces(state) -> void:
	var current_velocity = state.linear_velocity
	if current_velocity.length() > max_speed:
		# Slow the object down to exactly max_speed
		state.linear_velocity = current_velocity.normalized() * max_speed


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()
	print("bye")
	


func _on_health_component_health_depleted() -> void:
	queue_free()
	print("exploded!")
	



func _on_health_component_health_changed(diff: float) -> void:
	print("ouch")
	print(health_component.current_health)
