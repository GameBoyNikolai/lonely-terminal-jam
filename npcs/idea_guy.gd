extends "res://npcs/exchanger.gd"

func get_inputs():
	return {SocialResource.Type.NuclearCodes: 22, SocialResource.Type.Jokes: 15}
	
func get_output():
	return [SocialResource.Type.AppIdeas, 3]

func get_flavor_texts():
	return ["I'm writing up a design doc for the next open-world MMO with a robust physical building system and story where your choices matter."]
