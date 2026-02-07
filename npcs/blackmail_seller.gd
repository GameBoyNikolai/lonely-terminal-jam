extends "res://npcs/exchanger.gd"

func get_inputs():
	return {SocialResource.Type.Passwords: 50, SocialResource.Type.Rizz: 10}
	
func get_output():
	return [SocialResource.Type.Blackmail, 3]

func get_flavor_texts():
	return ["I've got some juicy details about the ol' muckety-mucks. You don't have money?? Better convince me why you need this dirt...",
			"I could hack into anyone's social media, so long as you have their passwords"]
