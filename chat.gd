extends Control

var npc: Node3D
var player: Node3D

@export var dialog_panel: Node

var dialog_lines: Array
var current_line = 0

# Called when the node enters the scene tree for the first time.
func _ready():
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if visible and Input.is_action_just_pressed("interact"):
		current_line += 1
		if current_line < dialog_lines.size():
			dialog_panel.say(dialog_lines[current_line])
		else:
			finish()

func start(in_npc, in_player, lines):
	dialog_lines = lines
	
	dialog_panel.show()
	dialog_panel.say(dialog_lines[current_line])
	
	self.show()
	self.npc = in_npc
	self.player = in_player


func finish():
	if current_line >= dialog_lines.size() - 1:
		self.npc.on_success()
	else:
		self.npc.on_fail()

	self.hide()
	dialog_panel.hide()
