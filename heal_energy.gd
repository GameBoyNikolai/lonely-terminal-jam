extends Control

var npc: Node3D
var player: Node3D

@export var dialog_panel: Node

# Called when the node enters the scene tree for the first time.
func _ready():
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if Input.is_action_just_pressed("exit") and self.visible:
		self._on_leave_pressed()


func start(in_npc, in_player, inputs, text):
	dialog_panel.show()
	dialog_panel.say(text)
	
	self.show()
	print(in_npc, in_player)
	self.npc = in_npc
	self.player = in_player
	print(npc, player)
	
	$HBoxContainer/VBoxContainer/Label.text = "Pay:\n"
	for input in inputs:
		$HBoxContainer/VBoxContainer/Label.text += "- %dx %s" % [inputs[input], SocialResource.name(input)]
	
	if not player.has_resources(inputs):
		$HBoxContainer/VBoxContainer/HBoxContainer/Pay.disabled = true


func _on_pay_pressed():
	self.npc.on_success()
	finish()


func _on_leave_pressed():
	finish()
	
	
func finish():
	self.npc.on_fail()	
	self.hide()
	dialog_panel.hide()
