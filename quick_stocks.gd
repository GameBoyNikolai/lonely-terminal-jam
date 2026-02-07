extends Control

var npc: Node3D
var player: Node3D

@export var dialog_panel: Node
@export var qte_game: Node

var stories = [
	"Did you know insider trading can happen outdoors? Crazy.",
	"It's obvious isn't it? The existence of Day Traders cleary implies the existence of Night Traders.",
	"I once secured the merger of Bacefook with 12 local governments."
]

# Called when the node enters the scene tree for the first time.
func _ready():
	pass


func start(in_npc, in_player):
	dialog_panel.show()
	dialog_panel.say(".")
	
	self.show()
	self.npc = in_npc
	self.player = in_player
	
	qte_game.start()
	qte_game.gained_item.connect(self.npc.grant_item)


func finish():
	self.npc.on_success()

	self.hide()
	dialog_panel.hide()
