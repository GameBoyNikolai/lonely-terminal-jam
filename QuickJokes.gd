extends Control

var npc: Node3D
var player: Node3D

@export var dialog_panel: Node
@export var qte_game: Node

var jokes = [
	"And then I said, 'Water, I hardly know her!'",
	"What do you call a Blarg on the 3rd of May? Heck if I know!",
	"Oh here's one, my wife laughs briefly at it before asking me when I'm getting a job",
]

# Called when the node enters the scene tree for the first time.
func _ready():
	pass

func start(in_npc, in_player):
	dialog_panel.show()
	dialog_panel.say("Oh you want a joke? I just happen to be a stand-up comedian in my free time.")
	
	self.show()
	self.npc = in_npc
	self.player = in_player
	
	qte_game.start()
	qte_game.gained_item.connect(self.npc.grant_item)


func finish():
	self.npc.on_success()

	self.hide()
	dialog_panel.hide()
