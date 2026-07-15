extends CharacterBody2D
class_name Player


const BULLET = preload("uid://cvjjjtwj6gsuj")
@onready var firing_point: Marker2D = $FiringPoint
var bullet_instance: Node2D 
@export var PUSH_FORCE: int
@export var MIN_PUSH_FORCE: int

func _input(event: InputEvent) -> void:
	pass


func _physics_process(delta: float) -> void:
	move_and_slide()
	#shoot()
	
	
#func shoot() -> void:
	#bullet_instance = BULLET.instantiate() 
	#get_tree().root.add_child(bullet_instance)
	#bullet_instance.global_position = firing_point.global_position
	#bullet_instance.rotation = rotation
	#print(firing_point.global_position)
	#print(bullet_instance)
