extends "res://npcs/exchanger.gd"

func get_inputs():
	return {SocialResource.Type.Jokes: 9}
	
func get_output():
	return [SocialResource.Type.SobStories, 13]

func get_flavor_texts():
	return ["I was a murder witness on every planet I've visited. I'll tell you about them if you cheer me up."]
