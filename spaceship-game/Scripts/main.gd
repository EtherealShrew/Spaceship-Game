extends Node2D
const PLAYER = preload("uid://bftl88bkn1bux")
var player: Player
var camera: Camera2D
@export var upper_spawn_bound: float
@export var lower_spawn_bound: float
const MAIN_CAMERA = preload("uid://8s855hk3ae0w")

#ASTEROIDS:
const LARGE_ASTEROID_1 = preload("uid://puo727q1eie7")
const LARGE_ASTEROID_2 = preload("uid://cmxa6freskdt5")
const SMALL_ASTEROID_1 = preload("uid://jfp3rpqu7mkp")
const SMALL_ASTEROID_2 = preload("uid://cedm4ghgmgj2v")
const SMALL_ASTEROID_3 = preload("uid://cowlsc3k8obps")
const SMALL_ASTEROID_4 = preload("uid://dchykcjkksqqj")
var asteroid_variants: Array[PackedScene] = [
LARGE_ASTEROID_1, 
LARGE_ASTEROID_2, 
SMALL_ASTEROID_1, 
SMALL_ASTEROID_2,
SMALL_ASTEROID_3, 
SMALL_ASTEROID_4,
LARGE_ASTEROID_1,
LARGE_ASTEROID_2
]
@onready var asteroid_timer: Timer = $AsteroidTimer

func spawn_asteroid():
	var variant = asteroid_variants[randi() % asteroid_variants.size()]
	var instance = variant.instantiate()
	add_child(instance)
	instance.global_position.x = randf_range(-1500, 1500)
	var spawn_area: int = randi_range(0, 1)
	if spawn_area == 1:
		instance.global_position.y = randf_range(lower_spawn_bound, upper_spawn_bound)
	else:
		instance.global_position.y = randf_range( -upper_spawn_bound, -lower_spawn_bound)
	instance.look_at(player.global_position)
	instance.apply_central_impulse((player.global_position - instance.global_position).normalized().rotated(deg_to_rad(randf_range(-90, 90))) * randf_range(75, 300))
	instance.rotation_degrees = randf_range(0, 359)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	player = PLAYER.instantiate()
	add_child(player)
	print(player)
	camera = MAIN_CAMERA.instantiate()
	add_child(camera)



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if asteroid_timer.is_stopped():
		spawn_asteroid()
		asteroid_timer.start(1.5)
		
