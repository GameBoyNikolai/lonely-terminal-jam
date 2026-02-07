extends Node2D

@export var spawn_time = 0.9
@export var zone_center = 0.45
@export var zone_size = 0.1
@export var forgiveness_factor = 0.01

@export var speed = 0.3
@export var speed_variance = 0.2

@export var progress_increment = 40

var time_to_next_spawn = 0

class BallData:
	var active = true
	var ball_inst: Node2D
	var progress = 0
	var direction = 1
	var speed = 1
	
var balls: Array[BallData] = []

var balls_in_zone: Dictionary = {}

signal gained_item

func _ready():
	print($Background.gradient.offsets)
	
	var start = zone_center - zone_size
	var end = zone_center + zone_size
	$Background.gradient.offsets = [0, start - 0.1, start, end, end + 0.1, 1]
	
	# resampe curve
	var new_points = []
	var path_follow_points = []
	for i in range($Background.points.size() - 1):
		var first = $Background.points[i]
		var second = $Background.points[i + 1]
		
		path_follow_points.append(first)
		
		for j in range(100):
			new_points.append(first.lerp(second, j / 100.0))
		#new_points.append(second)
	path_follow_points.append($Background.points[$Background.points.size() - 1])
	
	$Background.clear_points()
	$Background/Path2D.curve.clear_points()
	for point in new_points:
		$Background.add_point(point)
		
	for point in path_follow_points:
		$Background/Path2D.curve.add_point(point)
	self.queue_redraw()
	
func start():
	visible = true
	
func update_balls(delta):
	var start = zone_center - zone_size - forgiveness_factor
	var end = zone_center + zone_size + forgiveness_factor
		
	for ball in balls:
		if not ball.active:
			continue
			
		ball.progress = ball.progress + delta * ball.direction * ball.speed
		
		if ball.progress > 1 or ball.progress < 0:
			kill(ball)
		else:
			var path = $Background/Path2D/CirclePath
			path.progress_ratio = ball.progress
			ball.ball_inst.position = path.position
			
		if ball.progress > start and ball.progress < end:
			ball.ball_inst.position.y -= 25
			balls_in_zone[ball] = true
		else:
			balls_in_zone.erase(ball)
			
func new_ball():
	var start = 0
	var direction = 1
	if randi_range(0, 10) > 5:
		start = 1
		direction = -1
	
	var data = BallData.new()
	data.ball_inst = $Circle.duplicate()
	add_child(data.ball_inst)
	data.progress = start
	data.direction = direction
	data.speed = speed + randf() * speed_variance
		
	balls.append(data)
	
func kill(ball):
	ball.active = false
	ball.ball_inst.position = Vector2(-81, -81)

func add_progress(amount):
	if amount < 0:
		$MissSound.play()
		$ProgressBar.value += amount
	else:
		$HitSound.play()		
		var remainder = $ProgressBar.value + amount - 100
		if remainder >= 0:
			$ProgressBar.value = remainder
			gained_item.emit(1)
			$ItemGain.play()
		else:
			$ProgressBar.value += amount

func _process(delta):
	#var path = $Background/Path2D/CirclePath
	#path.progress_ratio += delta
	#
	#$Circle.position = path.position
	#$Circle.duplicate()
	
	if not visible:
		return
	
	time_to_next_spawn -= delta
	if time_to_next_spawn <= 0:
		time_to_next_spawn = spawn_time + randf_range(-0.2, 0.4)
		new_ball()
	
	update_balls(delta)
	
	if Input.is_action_just_pressed("interact"):
		if balls_in_zone.size() == 0:
			add_progress(-progress_increment/2)
		else:
			for ball in balls_in_zone:
				add_progress(progress_increment)
				kill(ball)
			balls_in_zone.clear()



