extends Node2D

@export_color_no_alpha var target_color = Color.CADET_BLUE
@export_color_no_alpha var background_color = Color.DIM_GRAY

@export var zone_size = 0.02
@export var min_1 = 0.3
@export var max_1 = 0.5

@export var min_2 = 0.6
@export var max_2 = 0.7

@export var min_3 = 0.8
@export var max_3 = 0.9

var direction = 1
var progress = 0

func _ready():
	var center_1 = randf_range(min_1, max_1)
	var center_2 = randf_range(min_2, max_2)
	var center_3 = randf_range(min_3, max_3)
	$Course.gradient.offsets = [
		0, 
		center_1 - zone_size - 0.01, center_1 - zone_size,
		center_1 + zone_size, center_1 + zone_size + 0.01,
		center_2 - zone_size - 0.01, center_2 - zone_size,
		center_2 + zone_size, center_2 + zone_size + 0.01,
		center_3 - zone_size - 0.01, center_3 - zone_size,
		center_3 + zone_size, center_3 + zone_size + 0.01,
		1
	]
	$Course.gradient.colors = [
		background_color,
		background_color,
		target_color,
		target_color,
		background_color,
		background_color,
		target_color,
		target_color,
		background_color,
		background_color,
		target_color,
		target_color,
		background_color,
	]
	
	var num_samples = 300
	var points = []
	for i in range(num_samples):
		$Path/Follow.progress_ratio = float(i) / num_samples
		points.append($Path/Follow.position)
		
	$Course.clear_points()
	for point in points:
		$Course.add_point(point)
	
func start():
	visible = true
	
func _process(delta):
	var path = $Path/Follow
	progress += delta / 3 * direction
	
	if progress > 1:
		progress = 1
		direction = -1
	elif progress < 0:
		progress = 0
		direction = 1
		
	path.progress_ratio = progress
	
	$Arrow.position = path.position
	$Arrow.rotation = path.rotation
	$Arrow.position += Vector2(0, -30).rotated(path.rotation)
	
	if not visible:
		return




