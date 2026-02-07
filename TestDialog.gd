extends Control

var npc: Node3D

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func start(npc):
	show()
	self.npc = npc


func _on_yes_pressed():
	npc.on_success()
	self.hide()


func _on_no_pressed():
	npc.on_fail()
	self.hide()
