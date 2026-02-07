extends "res://npcs/exchanger.gd"

func get_inputs():
	return {SocialResource.Type.Jokes: 2*14, SocialResource.Type.SobStories: 4*14}
	
func get_output():
	return [SocialResource.Type.Passwords, 3*16]

func get_flavor_texts():
	return ["I've got a few bank accounts lying around I don't need anymore"]
