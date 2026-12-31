extends Node2D

@export var player: CharacterBody2D

func _process(delta) -> void:
	global_position = player.global_position
