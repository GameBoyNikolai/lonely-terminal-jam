extends "res://npcs/exchanger.gd"

func get_inputs():
	return {SocialResource.Type.Jokes: 15}
	
func get_output():
	return [SocialResource.Type.PartyTricks, 30]

func get_flavor_texts():
	return ["Ever seen that cool trick where you pretend to remove a finger? I haven't figured out how to reattach mine yet."]
