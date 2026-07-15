class_name HealthComponent
extends Node


signal max_health_changed(diff: float)
signal health_changed(diff: float)
signal health_depleted

@export var max_health: float : set = set_max_health, get = get_max_health
@export var immortality: bool = false : set = set_immortality, get = get_immortality

@export var immortality_timer: Timer = null

@onready var current_health: float = max_health : set = set_health, get = get_health

func set_max_health(value: float):
	var clamped_value = 1 if value <= 0 else value
	
	if not clamped_value == max_health:
		var difference = clamped_value - max_health
		max_health_changed.emit(difference)
		max_health = clamped_value
		
		if current_health > max_health:
			current_health = max_health
	
func get_max_health() -> float:
	return max_health

func set_immortality(value: bool):
	immortality = value
	
func get_immortality() -> bool:
	return immortality
	
func set_temporary_immortality(time: float):
	if immortality_timer == null: #i.e. we havent created one yet	
		immortality_timer = Timer.new()
		immortality_timer.one_shot = true
		add_child(immortality_timer)
		
	if immortality_timer.timeout.is_connected(set_immortality):
		immortality_timer.timeout.disconnect(set_immortality)
	
	immortality_timer.set_wait_time(time)
	immortality_timer.timeout.connect(set_immortality.bind(false)) # this connects the timeout signal to the already defined set_immortality function, and tells it to pass in the argument of False
	immortality = true #this is so it's immortal until the timer runs out
	immortality_timer.start()
	
func get_health() -> float:
	return current_health
	
func set_health(value: float):
	if value < current_health and immortality:
		return
	var clamped_value = clampf(value, 0, max_health)
	if clamped_value != current_health:
		var difference = clamped_value - current_health
		current_health = clamped_value
		health_changed.emit(difference)
		
		if current_health == 0:
			health_depleted.emit()
	print(clamped_value)
