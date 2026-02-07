extends "res://npcs/npc.gd"

@export var level = 1

func get_values():
	match level:
		1:
			return {SocialResource.Type.SobStories: 7}
		2:
			return {SocialResource.Type.SobStories: 17}
			
func get_energy():
	match level:
		1:
			return 25
		2:
			return 80
			
func negate(vals):
	var negated = {}
	for type in vals:
		negated[type] = -vals[type]
	return negated
	
var flavor_texts = [
	"You can have a turn with my bed, but you're gonna need to tell me a great bed time story first."
]

func interact(dlg):
	dlg.get_node("HealEnergy").start(self, active_player, get_values(), flavor_texts.pick_random())

func handle_success():
	self.active_player.add_resources(negate(get_values()))
	self.active_player.add_energy(get_energy())
