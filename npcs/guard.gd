extends "res://npcs/npc.gd"

var unlocked = false

@export var gates: Array[Node3D]
@export var resource: SocialResource.Type = SocialResource.Type.Jokes
@export var cost = 15
@export var flavor_text: Array[String]

func can_interact():
	return not unlocked

func interact(dlg):
	dlg.get_node("TakeResource").start(self, active_player, resource, cost, flavor_text.pick_random())

func handle_success():
	unlocked = true
	
	self.active_player.add_resources({SocialResource.Type.Jokes: -cost})
	
	for gate in gates:
		gate.position.y += 0.7
