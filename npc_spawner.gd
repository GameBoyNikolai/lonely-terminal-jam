extends Node3D

@export var npc_variants: Array[Node3D]
@export var num_copies: int = 2

@export var time_at_hub: float = 45
@export var spawn_frequency: float = 60
@export var num_spawn_lanes: int = 2

@export var walk_speed = 0.5

@export var vanish_to_hub_path_a: Array[Node3D]
@export var vanish_to_hub_path_b: Array[Node3D]

@export var vanish_to_hub_path_c: Array[Node3D]
@export var vanish_to_hub_path_d: Array[Node3D]

@export var hub_center: Node3D
@export var hub_radius: float = 5

var npc_pool = []
var hiding_pos

enum Stage {
	PathIn,
	PathToHub,
	AtHub,
	HubToPath,
	PathOut,
	Done,
}

class NPCState:
	var npc
	var stage: Stage
	var progress: float
	var hub_pos: Vector2
	var mix: float
	var entry_path
	
var npc_lane_states: Array[Array]
var npc_lane_spawn_timer: Array[float]

func _ready():
	if vanish_to_hub_path_a.is_empty():
		return
	
	for variant in npc_variants:
		hiding_pos = variant.position
		npc_pool.append(variant)
		for i in range(num_copies - 1):
			var copy = variant.duplicate()
			copy.randomize_texture()
			add_child(copy)
			npc_pool.append(copy)
	
	for i in range(num_spawn_lanes):
		npc_lane_spawn_timer.append(float(i) / num_spawn_lanes * spawn_frequency)
		npc_lane_states.append([])
		
	for obj in vanish_to_hub_path_a:
		obj.hide()
		$PathA.curve.add_point(Vector2(obj.position.x, obj.position.z))
		
	for obj in vanish_to_hub_path_b:
		obj.hide()
		$PathB.curve.add_point(Vector2(obj.position.x, obj.position.z))
		
	for obj in vanish_to_hub_path_c:
		obj.hide()
		$PathC.curve.add_point(Vector2(obj.position.x, obj.position.z))
		
	for obj in vanish_to_hub_path_d:
		obj.hide()
		$PathD.curve.add_point(Vector2(obj.position.x, obj.position.z))
		
	hub_center.hide()
	
func _process(delta):
	if vanish_to_hub_path_a.is_empty():
		return
		
	for i in range(num_spawn_lanes):
		npc_lane_spawn_timer[i] -= delta
		if npc_lane_spawn_timer[i] <= 0:
			try_spawn_npc(i)
			npc_lane_spawn_timer[i] = spawn_frequency
			
		var done_npcs = []
		for state in npc_lane_states[i]:
			if not state.npc.dialog_open:
				update_npc(state, delta)
			
			if state.stage == Stage.Done:
				done_npcs.append(state)
				
		for state in done_npcs:
			recycle_npc(state)
			npc_lane_states[i].erase(state)

func get_path_position(progress, mix, path_option) -> Vector2:
	var follow_a = $PathA/Follow
	var follow_b = $PathB/Follow
	
	if path_option == 1:
		follow_a = $PathC/Follow
		follow_b = $PathD/Follow
	
	follow_a.progress_ratio = progress
	follow_b.progress_ratio = progress
	
	return follow_a.position.lerp(follow_b.position, mix)
	
func path_delta(delta, mix, path_option):
	var dist = 0
	for i in range(10):
		var start_pt = get_path_position(float(i) / 10, mix, path_option)
		var end_pt = get_path_position(float(i + 1) / 10, mix, path_option)
		dist += start_pt.distance_to(end_pt)
	
	return delta / (dist / walk_speed)
	
func path_to_hub_delta(delta, point_a, point_b):
	return delta / (point_a.distance_to(point_b) / walk_speed)
			
func update_npc(state, delta):
	match state.stage:
		Stage.PathIn:
			state.progress += path_delta(delta, state.mix, state.entry_path)
			var pos = get_path_position(state.progress, state.mix, state.entry_path)
			state.npc.position.x = pos.x
			state.npc.position.z = pos.y
			
			state.npc.is_moving = true
			
			if state.progress >= 1:
				state.progress = 0
				state.stage = Stage.PathToHub
			
		Stage.PathToHub:
			var path_end = get_path_position(1.0, state.mix, state.entry_path)			
			state.progress += path_to_hub_delta(delta, path_end, state.hub_pos)
			var pos = path_end.lerp(state.hub_pos, state.progress)
			state.npc.position.x = pos.x
			state.npc.position.z = pos.y
			
			state.npc.is_moving = true
			
			if state.progress >= 1:
				state.progress = 0
				state.stage = Stage.AtHub
			
		Stage.AtHub:
			state.progress += delta
			if state.progress >= time_at_hub and not state.npc.dialog_open:
				state.progress = 0
				state.stage = Stage.HubToPath
				
			state.npc.is_moving = false
				
		Stage.HubToPath:
			var path_end = get_path_position(1.0, state.mix, (state.entry_path + 1) % 2)			
			state.progress += path_to_hub_delta(delta, path_end, state.hub_pos)
			var pos = path_end.lerp(state.hub_pos, 1.0 - state.progress)
			state.npc.position.x = pos.x
			state.npc.position.z = pos.y
			
			state.npc.is_moving = true
			
			if state.progress >= 1:
				state.progress = 0.0
				state.stage = Stage.PathOut
				
		Stage.PathOut:
			state.progress += path_delta(delta, state.mix, (state.entry_path + 1) % 2)
			var pos = get_path_position(1.0 - state.progress, state.mix, (state.entry_path + 1) % 2)
			state.npc.position.x = pos.x
			state.npc.position.z = pos.y
			
			state.npc.is_moving = true
			
			if state.progress >= 1:
				state.stage = Stage.Done
				
		_: pass
		
			
func try_spawn_npc(lane):
	if npc_pool.is_empty():
		return
		
	var npc = npc_pool.pick_random()
	npc_pool.erase(npc)
	
	var state = NPCState.new()
	state.npc = npc
	state.progress = 0.0
	state.stage = Stage.PathIn
	state.mix = randf()
	
	state.entry_path = randi_range(0, 1)
	
	var hub_center2 = Vector2(hub_center.position.x, hub_center.position.z)
	state.hub_pos = hub_center2 + Vector2(randf_range(-hub_radius, hub_radius), randf_range(-hub_radius, hub_radius))
	
	npc_lane_states[lane].append(state)

func recycle_npc(state):
	npc_pool.append(state.npc)
	state.npc.position = hiding_pos
