extends "res://npcs/npc.gd"

var done_schpiel = false

func interact(dlg):
	if not done_schpiel:
		dlg.get_node("Chat").start(self, active_player,
		[
			"You don't get to be president of anything without a little crime.",
			"I simply can't let you leave, this port requires staffing. You understand right?",
			"Nobody would work in this trash pit voluntarily."
		])
	else:
		dlg.get_node("TakeResource").start(self, active_player, SocialResource.Type.AppIdeas, 52, "I really could use a good Idea Guy...")

func handle_success():
	if not done_schpiel:
		done_schpiel = true
	else:
		active_player.win()
	
func handle_fail():
	pass
