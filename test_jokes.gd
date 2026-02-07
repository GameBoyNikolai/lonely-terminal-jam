extends Control

var npc: Node3D
var player: Node3D

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func start(npc, player):
	self.show()
	self.npc = npc
	self.player
	
	#$SpeechBox.show()
	#dialog_panel.say("Oh you want a joke? I just happen to be a stand-up comedian in my free time.")


func _on_yes_pressed():
	self.npc.on_success({SocialResource.Type.Jokes: 3})
	self.hide()


func _on_no_pressed():
	self.npc.on_fail()
	self.hide()
