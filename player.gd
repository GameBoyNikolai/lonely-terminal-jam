extends CharacterBody3D

@export var speed: float = 13
@export var cam_speed: float

var target: CharacterBody3D

var target_velocity = Vector3.ZERO
var allowed_to_move: bool = true

var lookat_angle: float
var has_key = false

class Inventory:
	var resources: Dictionary = {
		SocialResource.Type.Jokes: 0,
		SocialResource.Type.SobStories: 0,
		SocialResource.Type.Passwords: 0,
		SocialResource.Type.Rizz: 0,
		SocialResource.Type.PartyTricks: 0,
		SocialResource.Type.Blackmail: 0,
		SocialResource.Type.InsiderTradingTips: 0,
		SocialResource.Type.NuclearCodes: 0,
		SocialResource.Type.AppIdeas: 0,
	}
	
var inventory: Inventory
@export var energy = 100

signal inventory_changed
signal energy_changed

func _ready():
	inventory = Inventory.new()
	
func _process(delta):
	if Input.is_action_just_pressed("debug_1"):
		add_resources({0: 100})
	if Input.is_action_just_pressed("debug_2"):
		add_resources({1: 100})
	if Input.is_action_just_pressed("debug_3"):
		add_resources({2: 100})
	if Input.is_action_just_pressed("debug_4"):
		add_resources({3: 100})
	if Input.is_action_just_pressed("debug_5"):
		add_resources({4: 100})
	if Input.is_action_just_pressed("debug_6"):
		add_resources({5: 100})
	if Input.is_action_just_pressed("debug_7"):
		add_resources({6: 100})
	if Input.is_action_just_pressed("debug_8"):
		add_resources({7: 100})
	if Input.is_action_just_pressed("debug_9"):
		add_resources({8: 100})
		
	if not allowed_to_move:
		# we're in a dialog
		energy -= delta * 0.7
		if energy < 0:
			energy = 0
		if energy > 100:
			energy = 100
		
		energy_changed.emit(energy)	
	
func _physics_process(delta):
	target_velocity = Vector3.ZERO
	
	if Input.is_action_pressed("look_left"):
		lookat_angle -= delta * 2 * PI * cam_speed
	if Input.is_action_pressed("look_right"):
		lookat_angle += delta * 2 * PI * cam_speed
	rotation.y = lookat_angle
	
	if allowed_to_move:
		if Input.is_action_pressed("move_left"):
			target_velocity.x -= 1
		if Input.is_action_pressed("move_right"):
			target_velocity.x += 1
			
		if Input.is_action_pressed("move_backward"):
			target_velocity.z += 1
		if Input.is_action_pressed("move_forward"):
			target_velocity.z -= 1
			
		target_velocity.y = -1
		
		target_velocity = target_velocity.rotated(Vector3.UP, lookat_angle)
		
	if target_velocity.length_squared() > 0.0:
		velocity = target_velocity.normalized() * speed
		
		# decrease energy while moving
		var vel_xz = target_velocity
		vel_xz.y = 0
		if vel_xz.length_squared() > 0.1:
			if $Pivot/Sprite3D/AnimationPlayer.current_animation != "walk":
				$Pivot/Sprite3D/AnimationPlayer.current_animation = "walk"
		else:
			$Pivot/Sprite3D/AnimationPlayer.current_animation = "idle"
	else:
		velocity = Vector3.ZERO
		
	move_and_slide()
	
func can_move(val: bool):
	allowed_to_move = val
	
func can_talk():
	return allowed_to_move
	
func add_resources(resources):
	for type in resources:
		inventory.resources[type] += resources[type]
	inventory_changed.emit(inventory) 
	
func has_resources(resources):
	for type in resources:
		if inventory.resources[type] < resources[type]:
			return false
	return true
	
func max_multiple(resources):
	var max_mults = []
	for type in resources:
		max_mults.append(floor(inventory.resources[type] / resources[type]))
		
	return max_mults.reduce(func(l, r): return max(l, r), 0)
	
func add_energy(amount):
	energy += amount
	if energy < 0:
		energy = 0
	if energy > 100:
		energy = 100

	energy_changed.emit(energy)	
		
func pick_up_key():
	self.has_key = true
	$HUD/KeyFound/AnimationPlayer.current_animation = "key_found"
	$HUD/KeyFound/AnimationPlayer.play()

func win():
	self.can_move(false)
	$HUD/Win.show()
