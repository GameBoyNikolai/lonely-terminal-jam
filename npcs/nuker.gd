extends "res://npcs/exchanger.gd"

func get_inputs():
	return {SocialResource.Type.InsiderTradingTips: 35, SocialResource.Type.Rizz: 15}
	
func get_output():
	return [SocialResource.Type.NuclearCodes, 25]

func get_flavor_texts():
	return ["They lost my atomics AND my luggage! I guess I don't really need these nuclear codes anymore..."]
