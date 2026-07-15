extends Node
var move_direction: Vector2
@export var fly_speed: float
@export var fly_acceleration: float
@export var dash_speed: float
@export var dash_acceleration: float
@export var max_velocity: float
@export var max_dash_velocity: float
@export var dash_time: float
@onready var player: CharacterBody2D = $".."
@onready var state_chart: StateChart = $"../StateChart"
var dash_target_pos: Vector2
var vector_to_mouse: Vector2
@onready var dash_timer: Timer = $DashTimer
@export var PUSH_FORCE: float
@export var DASH_PUSH_FORCE: float
var current_push_force:float
@export var MIN_PUSH_FORCE: float


func _ready() -> void:
	pass

func _physics_process(delta: float) -> void:
	pass

	
	
func look_at_mouse() -> void:
	player.rotate(player.get_angle_to(player.get_global_mouse_position()) + deg_to_rad(90))
	player.rotation_degrees = wrap(player.rotation_degrees, 0, 360)
	
func push_colliders() -> void:
	for i in player.get_slide_collision_count():
		var c = player.get_slide_collision(i)
		if c.get_collider() is RigidBody2D:
			var impulse_force = (current_push_force * player.velocity.length() / max_velocity) + MIN_PUSH_FORCE
			c.get_collider().apply_central_impulse(-c.get_normal() * impulse_force)
	

func _on_normal_state_entered() -> void:
	current_push_force = PUSH_FORCE
	
	
func _on_normal_state_input(event: InputEvent) -> void:
	move_direction.x = Input.get_axis("MoveLeft", "MoveRight")
	move_direction.y = Input.get_axis("MoveUp", "MoveDown")
	if Input.is_action_just_pressed("Dash"):
		state_chart.send_event("start_dashing")
		print("dash")

func _on_normal_state_physics_processing(delta: float) -> void:
	#print(player.velocity)
	if move_direction.abs().x > 0:
		var x_velocity: float = player.velocity.move_toward((move_direction.normalized() * fly_speed), fly_acceleration).x
		x_velocity = clamp(x_velocity, max_velocity * -1, max_velocity) 
		player.velocity.x = x_velocity
	else:
		player.velocity.x = player.velocity.move_toward(Vector2.ZERO, fly_acceleration).x
		
	if move_direction.abs().y > 0:
		var y_velocity: float = player.velocity.move_toward((move_direction.normalized() * fly_speed), fly_acceleration).y
		y_velocity = clamp(y_velocity, max_velocity * -1, max_velocity) 
		player.velocity.y = y_velocity
	else:
		player.velocity.y = player.velocity.move_toward(Vector2.ZERO, fly_acceleration).y
		
	push_colliders()
	look_at_mouse()
	

func _on_dash_state_entered() -> void:
	dash_target_pos = player.get_global_mouse_position()
	dash_timer.start(dash_time)
	vector_to_mouse = player.position.direction_to(dash_target_pos)
	current_push_force = DASH_PUSH_FORCE
func _on_dash_state_physics_processing(delta: float) -> void:
	player.velocity = vector_to_mouse * dash_speed
	print(vector_to_mouse)
	if dash_timer.is_stopped():
		state_chart.send_event("stop_dashing")
		print("stop")
		
	push_colliders()


func _on_dash_state_exited() -> void:
	player.velocity = vector_to_mouse * fly_speed
