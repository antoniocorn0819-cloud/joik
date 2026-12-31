extends Node2D

const CLOUD: PackedScene = preload("res://Scenes/Backgrounds/Prologue/big_cloud.tscn")

var small_cloud_textures: Array[Texture2D] = [
	preload("res://Assets/Sprites/Backgrounds/Pro/Small Clouds/p_small_cloud1.png"),
	preload("res://Assets/Sprites/Backgrounds/Pro/Small Clouds/p_small_cloud3.png"),
	preload("res://Assets/Sprites/Backgrounds/Pro/Small Clouds/Small Cloudsp_small)cloud2.png")
]
var large_cloud_textures: Array[Texture2D] = [
	preload("res://Assets/Sprites/Backgrounds/Pro/Big Clouds/p_big_cloud1.png"),
	preload("res://Assets/Sprites/Backgrounds/Pro/Big Clouds/p_big_cloud2.png"),
	preload("res://Assets/Sprites/Backgrounds/Pro/Big Clouds/p_big_cloud3.png")
]




const HORIZONTAL_RANGE: Vector2 = Vector2(-4000, 4000)
const VERTICAL_RANGE: Vector2 = Vector2(-3000, 3000)

const VELOCITY: Vector2 = Vector2(300, 0)

const BIG_DISTANCE_RANGE: Vector2 = Vector2(0.4, 0.55)
const SMALL_DISTANCE_RANGE: Vector2 = Vector2(0.15, 0.23)

const SMALL_COUNT: int = 20
const BIG_COUNT: int = 5

var cloud_array: Array


var previous_position: Vector2

func _ready() -> void:
	
	
	previous_position = global_position
	
	var i: int = 0
	
	while i<SMALL_COUNT:

		var cloud: Cloud = CLOUD.instantiate()
		cloud.distance_factor = randf_range(SMALL_DISTANCE_RANGE.x, SMALL_DISTANCE_RANGE.y)
		cloud.drift_velocity = VELOCITY
		cloud.horizontal_range = HORIZONTAL_RANGE
		cloud.vertical_range = VERTICAL_RANGE
		cloud.position = Vector2(randf_range(HORIZONTAL_RANGE.x, HORIZONTAL_RANGE.y), randf_range(VERTICAL_RANGE.x, VERTICAL_RANGE.y))
		cloud_array.append(cloud)
		add_child(cloud)
		cloud.sprite_2d.texture = small_cloud_textures.pick_random()
		i += 1
	
	i = 0
	
	while i<BIG_COUNT:
		var cloud: Cloud = CLOUD.instantiate()
		cloud.distance_factor = randf_range(BIG_DISTANCE_RANGE.x, BIG_DISTANCE_RANGE.y)
		cloud.drift_velocity = VELOCITY
		cloud.horizontal_range = HORIZONTAL_RANGE
		cloud.vertical_range = VERTICAL_RANGE
		cloud.position = Vector2(randf_range(HORIZONTAL_RANGE.x, HORIZONTAL_RANGE.y), randf_range(VERTICAL_RANGE.x, VERTICAL_RANGE.y))
		
		cloud_array.append(cloud)
		add_child(cloud)
		cloud.sprite_2d.texture = large_cloud_textures.pick_random()
		i += 1
	cloud_array = merge_sort(cloud_array)
	
	var index: int = 0
	
	while index < cloud_array.size():
		var cloud: Cloud = cloud_array[index]
		cloud.z_index = -1000 + index
		index += 1
	
	
	
func sort_distance(index_a: int, index_b: int) -> float:
	var cloud_a: Cloud = cloud_array[index_a]
	var cloud_b: Cloud = cloud_array[index_b]
	
	if cloud_a.distance_factor > cloud_b.distance_factor:
		return true
	return false

func _physics_process(delta):
	var position_difference = previous_position - global_position
	for cloud in cloud_array:
		cloud.change_pos(position_difference)
	previous_position = global_position


# Copied in someone elses code lmao


func merge_sort(clouds: Array) -> Array:
	if clouds.size() <= 1:
		return clouds
	var mid = clouds.size() / 2
	var left = merge_sort(clouds.slice(0, mid))
	var right = merge_sort(clouds.slice(mid, clouds.size()))
	return merge(left, right)

func merge(left: Array, right: Array) -> Array:
	var result = []
	var i = 0
	var j = 0
	while i < left.size() and j < right.size():
		if left[i].distance_factor < right[j].distance_factor:
			result.append(left[i])
			i += 1
		else:
			result.append(right[j])
			j += 1

	while i < left.size():
		result.append(left[i])
		i += 1

	while j < right.size():
		result.append(right[j])
		j += 1

	return result
