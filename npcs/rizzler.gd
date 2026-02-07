extends "res://npcs/exchanger.gd"

@export var num_party_tricks = 100
@export var num_passwords = 82

@export var num_rizz = 3

@export var dialogs: Array[String]

func get_inputs():
	return {SocialResource.Type.PartyTricks: num_party_tricks, SocialResource.Type.Passwords: num_passwords}
	
func get_output():
	return [SocialResource.Type.Rizz, num_rizz]

func get_flavor_texts():
	return dialogs
