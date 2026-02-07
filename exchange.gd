extends Control

var npc: Node3D
var player: Node3D

@export var dialog_panel: Node
@export var qte_game: Node

var multiplier = 1
var multiplier_max

var inputs
var output

var time_left
var min_time
var max_time

# Called when the node enters the scene tree for the first time.
func _ready():
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass

func start(in_npc, in_player, in_inputs, in_output, max, min_t, max_t, flavor_text):
	inputs = in_inputs
	output = in_output
	
	multiplier_max = max
	dialog_panel.say(flavor_text[randi_range(0, flavor_text.size() - 1)])
	
	self.show()
	self.npc = in_npc
	self.player = in_player
	
	min_time = min_t
	max_time = max_t
	
	update_mult()
	

func finish():
	self.npc.on_success()

	self.hide()
	dialog_panel.hide()


func _on_start_pressed():
	$Gambling.hide()
	
	qte_game.start(time_left)
	qte_game.finished.connect(self.game_finished)

func game_finished(success):
	if success:
		$WinSound.play()
		self.npc.grant_item(multiplier)
		$Result.show()
		$Result/VBoxContainer/Label.text = "Negotiation Succesful!"
	else:
		$LoseSound.play()
		self.npc.grant_item(-ceil(multiplier / 2.0))
		$Result.show()
		$Result/VBoxContainer/Label.text = "Negotiation Failed!"
	
	$Result/VBoxContainer/Okay.pressed.connect(self.finish)

func update_mult():
	$Gambling/VBoxContainer/HBoxContainer/Mult.text = "x%d" % multiplier
	
	print(min_time, max_time, (multiplier - 1) / multiplier_max)
	time_left = lerp(min_time, max_time, (multiplier - 1) / multiplier_max)

	$VBoxContainer/GetItem.text = "Get %dx %s\nFor:" % [output[1] * multiplier, SocialResource.name(output[0])]
	
	for child in $VBoxContainer/VBoxContainer2.get_children():
		$VBoxContainer/VBoxContainer2.remove_child(child)
		
	for input_type in inputs:
		var label = Label.new()
		label.text = "- %dx %s" % [inputs[input_type] * multiplier, SocialResource.name(input_type)]
		$VBoxContainer/VBoxContainer2.add_child(label)

func _on_minus_pressed():
	if multiplier > 1:
		multiplier -= 1
	update_mult()
	$ClickSound.play()

func _on_plus_pressed():
	if multiplier < multiplier_max:
		multiplier += 1
	update_mult()	
	$ClickSound.play()

func _on_max_pressed():
	multiplier = multiplier_max
	update_mult()	
	$ClickSound.play()
