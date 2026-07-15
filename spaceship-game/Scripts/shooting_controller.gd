extends Node

const BULLET = preload("uid://cvjjjtwj6gsuj")
#@onready var reload_timer: Timer = $ReloadTimer
@onready var p: Player = $".."
@onready var firing_point: Marker2D = $"../FiringPoint"
var bullet_instance: Node2D 
@export var PUSH_FORCE: int
@export var MIN_PUSH_FORCE: int
@onready var state_chart: StateChart = $"../StateChart"
@export var firing_timer: Timer = null
@export var firing_time: float
@export var reload_timer: Timer = null
@export var reload_time: float
@onready var timer: Timer = $Timer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func shoot() -> void:
	bullet_instance = BULLET.instantiate()
	get_tree().root.add_child(bullet_instance)
	bullet_instance.global_position = firing_point.global_position
	bullet_instance.rotation = p.rotation
	print(firing_point.global_position)
	print(bullet_instance)



func _on_ready_state_input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("Shoot"):
		shoot()
		state_chart.send_event("start_firing")


func _on_ready_state_physics_processing(delta: float) -> void:
	pass
	

func _on_firing_state_entered() -> void:
	if firing_time == 0:
		state_chart.send_event("start_reloading")
		return
	if firing_timer == null: #i.e. we havent created one yet	
		firing_timer = Timer.new()
		firing_timer.one_shot = true
		add_child(firing_timer)
	firing_timer.set_wait_time(firing_time)
	firing_timer.timeout.connect(firing_timer_finished)
	firing_timer.start()
	
func firing_timer_finished() -> void:
	state_chart.send_event("start_reloading")


func _on_reloading_state_entered() -> void:
	if reload_timer == null: #i.e. we havent created one yet	
		reload_timer = Timer.new()
		reload_timer.one_shot = true
		add_child(reload_timer)
	reload_timer.set_wait_time(reload_time)
	reload_timer.start()
	

func _on_reloading_state_processing(delta: float) -> void:
	if reload_timer.is_stopped():
		state_chart.send_event("enter_ready")
