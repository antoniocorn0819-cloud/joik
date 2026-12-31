class_name Cloud extends Node2D


var vertical_range: Vector2
var horizontal_range: Vector2
var drift_velocity: Vector2
var distance_factor: float

@onready var sprite_2d: Sprite2D = $Sprite2D

func change_pos(displacement: Vector2) -> void:
	global_position += displacement * distance_factor
	rebound_check()

func _process(delta):
	change_pos(drift_velocity * delta * distance_factor) 

func rebound_check() -> void:
	if position.y <= vertical_range.x:
		position.y += 2*vertical_range.y - 100
		
	elif position.y >= vertical_range.y:
		position.y += 2*vertical_range.x + 100
	
	if position.x <= horizontal_range.x:
		position.x += 2*horizontal_range.y - 100
		print("rebound x right")
	elif position.x >= horizontal_range.y:
		position.x += 2*horizontal_range.x + 100
		print("rebound x left")
