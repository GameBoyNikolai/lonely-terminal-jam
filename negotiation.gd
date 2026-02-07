extends Node2D

@onready var center_pos = $Board/Center.position

const cell_size = 96

class Attack:
	var start_pos: Vector2
	var end_pos: Vector2
	var dir: Vector2
	var progress
	
func v_attack(col, dir):
	var attack = Attack.new()
	attack.start_pos = Vector2(col * cell_size, 0) + center_pos
	attack.start_pos += -dir * (1 + 3) * cell_size
	attack.end_pos = attack.start_pos + 9 * cell_size * dir
	
	return attack
	
func h_attack(row, dir):
	var attack = Attack.new()
	attack.start_pos = Vector2(0, row * cell_size) + center_pos
	attack.start_pos += -dir * (1 + 3) * cell_size
	attack.end_pos = attack.start_pos + 9 * cell_size * dir
	
	return attack
	
class AttackerState:
	var obj: Node2D
	var config: Attack
	var progress: float
	
var wave_types = []

var current_wave = []
var queued_wave = []

var goal_time
var current_time: float = 0

var lives = 3
var hurt_this_wave = false
@onready var original_scale = $Circle.scale

signal finished

func queue_wave():
	var chosen = wave_types.pick_random()
	for attack in chosen:
		var state = AttackerState.new()
		state.obj = $Arrow.duplicate()
		state.obj.position = attack.start_pos
		add_child(state.obj)
		#print(state.obj.get_children())
		#print(state.obj.find_child("Body"))
		#state.obj.get_node("Body").area_entered.connect(self._on_body_area_entered)
		
		state.config = attack
		state.progress = 0
		queued_wave.append(state)
		
func swap_waves():
	current_wave = queued_wave.duplicate()
	queued_wave.clear()
	hurt_this_wave = false
		
func _ready():
	wave_types = [
		[v_attack(-1, Vector2.DOWN), v_attack(1, Vector2.DOWN)],
		[v_attack(-1, Vector2.DOWN), v_attack(0, Vector2.DOWN)],
		[h_attack(0, Vector2.RIGHT), h_attack(1, Vector2.LEFT)],
		[v_attack(0, Vector2.UP), v_attack(1, Vector2.UP)],
		[h_attack(-1, Vector2.RIGHT), h_attack(1, Vector2.RIGHT)],
		[v_attack(0, Vector2.DOWN), v_attack(1, Vector2.UP)],
		[h_attack(1, Vector2.RIGHT), h_attack(-1, Vector2.RIGHT)],
	]

	queue_wave()
	swap_waves()
	
	#$Circle.get_node("Body").area_entered.connect(self._on_body_area_entered)
	

func _process(delta):
	if not self.visible:
		return
		
	current_time += delta
	$ProgressBar.value = (current_time / goal_time) * 100
	
	if current_time >= goal_time:
		finished.emit(true)
		self.visible = false
		
	var offset = Vector2.ZERO
	if Input.is_action_pressed("move_left"):
		offset -= Vector2(cell_size, 0)
	if Input.is_action_pressed("move_right"):
		offset += Vector2(cell_size, 0)
	if Input.is_action_pressed("move_backward"):
		offset += Vector2(0, cell_size)
	if Input.is_action_pressed("move_forward"):
		offset -= Vector2(0, cell_size)

	$Circle.position = center_pos + offset
	
	var done = true
	for attacker in current_wave:
		attacker.progress += delta
		attacker.obj.position = attacker.config.start_pos.lerp(attacker.config.end_pos, attacker.progress)
		
		if $Circle.position.distance_to(attacker.obj.position) < 20:
			print("dist: ", $Circle.position.distance_to(attacker.obj.position))
			self._on_body_area_entered(attacker.obj.get_node("Body"))
		
		if attacker.progress < 1:
			done = false
			
		if attacker.progress > 0.3 and queued_wave.is_empty():
			queue_wave()
	if done:
		for attacker in current_wave:
			attacker.obj.queue_free()
		current_wave.clear()
		swap_waves()

func start(total_time):
	self.show()
	goal_time = total_time

func _on_body_area_entered(area: Area2D):
	if hurt_this_wave:
		return
		
	print($Circle.position, area.get_parent().position, $Circle.position.distance_to(area.get_parent().position))
		
	$HitSound.play()
	hurt_this_wave = true
	lives -= 1
	
	$Circle.scale = lives / 3.0 * original_scale
	
	if lives == 0:
		finished.emit(false)
		self.visible = false
