extends "res://npcs/exchanger.gd"

func get_inputs():
	return {SocialResource.Type.Jokes: 5, SocialResource.Type.Blackmail: 1}
	
func get_output():
	return [SocialResource.Type.SobStories, 150]

func get_flavor_texts():
	return ["If you promise not to report me, I'll help you workshop those jokes"]
