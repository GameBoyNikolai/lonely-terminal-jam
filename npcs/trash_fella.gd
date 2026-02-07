extends "res://npcs/npc.gd"

var done_schpiel = false
var base_amount = 3

func interact(dlg):
	if not done_schpiel:
		dlg.get_node("Chat").start(self, active_player,
		[
			"You think you're the first person to be stranded here? Hardly. And you won't be the last.",
			"But you could stop the cycle.",
			"What's more lucrative than spaceway robbery? A killer App Idea.",
			"You made your way into the VIP lounge right? There's nothing a VIP loves more than a little insider trading.",
			"If you wring out every last idea from them, you just might be able to buy our freedom."			
		])
	else:
		dlg.get_node("QuickStocks").start(self, active_player)

func handle_success():
	if not done_schpiel:
		done_schpiel = true
	
func grant_item(num):
	active_player.add_resources({SocialResource.Type.InsiderTradingTips: num * base_amount})
	
func handle_fail():
	pass
