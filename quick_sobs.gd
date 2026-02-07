extends Control

var npc: Node3D
var player: Node3D

@export var dialog_panel: Node
@export var qte_game: Node

var stories = [
	""
]

# Called when the node enters the scene tree for the first time.
func _ready():
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
	#if visible and Input.is_action_just_pressed("exit"):
		#finish()


func start(in_npc, in_player):
	dialog_panel.show()
	dialog_panel.say("Nobody's life is as sad as mine.")
	
	self.show()
	self.npc = in_npc
	self.player = in_player
	
	qte_game.start()
	qte_game.gained_item.connect(self.npc.grant_item)


func finish():
	self.npc.on_success()

	self.hide()
	dialog_panel.hide()
