extends Control

var npc: Node3D
var player: Node3D

@export var dialog_panel: Node

# Called when the node enters the scene tree for the first time.
func _ready():
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func start(npc, player, resource, cost, text):
	dialog_panel.show()
	dialog_panel.say(text)
	
	self.show()
	self.npc = npc
	self.player = player
	
	$HBoxContainer/VBoxContainer/Label.text = "Pay %d %s?" % [cost, SocialResource.name(resource)]
	
	#qte_game.start()
	#qte_game.finished.connect(self.process_qte_result)
	
	if player.inventory.resources[resource] < cost:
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
