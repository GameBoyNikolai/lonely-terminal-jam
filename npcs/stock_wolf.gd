extends "res://npcs/exchanger.gd"

func get_inputs():
	return {SocialResource.Type.InsiderTradingTips: 50, SocialResource.Type.Blackmail: 2}
	
func get_output():
	return [SocialResource.Type.InsiderTradingTips, 300]

func get_flavor_texts():
	return ["Hold on I'm on the phone... Yes sell all of my bitcoin, except that special one I drew a mustache on",
			"Just a second, I'm negotiating a deal for Bacefook to buy 12 regional governments."]
