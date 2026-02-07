extends CharacterBody3D

var active_player

@export var dialog_manager: PackedScene = preload("res://npc_dialog.tscn")

@onready var interaction_info: Label3D = $UI/TradeInfo

var dialog_open = false
var dialog_inst = null

var is_moving = false

func _ready():
	interaction_info.text = ""
	randomize_texture()
	print("READY CALLED")		
		
func randomize_texture():
	if $Pivot/Sprite3D:
		print("  here")
		var options = [
			"res://aliens/alien_1.png",
			"res://aliens/alien_1_2.png",
			"res://aliens/alien_1_3.png",
			"res://aliens/alien_2.png",
			"res://aliens/alien_2_1.png",
			"res://aliens/alien_2_2.png",
			"res://aliens/alien_3.png",
			"res://aliens/alien_3_1.png",
			"res://aliens/alien_3_2.png",
			"res://aliens/alien_4.png",
			"res://aliens/alien_4_1.png",
			"res://aliens/alien_5.png",
			"res://aliens/alien_5_1.png",
			"res://aliens/alien_6.png",
			"res://aliens/alien_6_1.png",
			"res://aliens/alien_7.png",
			"res://aliens/alien_7_1.png",
		]
		$Pivot/Sprite3D.texture = load(options.pick_random())
		
		#$Pivot/Sprite3D.material_override.set_shader_parameter("sprite_texture", $Pivot/Sprite3D.texture)
		

func _on_interaction_area_body_entered(body):
	#if body.is_in_group("player"):
		#$UI/Talk.show()
		#active_player = body
	pass


func _on_interaction_area_body_exited(body):
	#if body.is_in_group("player") and !self.dialog_open:
		#$UI/Talk.hide()
		#active_player = null
	pass
		

func can_interact():
	return true
	
func handle_success():
	pass
	
func handle_fail():
	pass

func _process(delta):
	if $Pivot/Sprite3D/AnimationPlayer:
		if is_moving:
			$Pivot/Sprite3D/AnimationPlayer.current_animation = "walk"
		else:
			$Pivot/Sprite3D/AnimationPlayer.current_animation = ""
	
	$UI.hide()
	var potential_player = null
	for body in $InteractionArea.get_overlapping_bodies():
		if body.is_in_group("player"):
			if body.can_talk():
				potential_player = body
				$UI.show()
	
	if Input.is_action_just_pressed("interact") and potential_player != null and !self.dialog_open and can_interact():
		active_player = potential_player
		active_player.can_move(false)
		self.dialog_open = true
		dialog_inst = dialog_manager.instantiate()
		add_child(dialog_inst)
		
		$/root/MusicPlayer.start_dialog()
		interact(dialog_inst)
		
func interact(dlg):
	pass
		
func on_success():
	$/root/MusicPlayer.end_dialog()
	handle_success()
	
	active_player.can_move(true)
	self.dialog_open = false
	
	if dialog_inst != null:
		dialog_inst.queue_free()
		dialog_inst = null
	
func grant_item(num):
	pass
	
func on_fail():
	$/root/MusicPlayer.end_dialog()
	handle_fail()
	
	active_player.can_move(true)
	self.dialog_open = false
	
	if dialog_inst != null:
		dialog_inst.queue_free()
		dialog_inst = null
	
