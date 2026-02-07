extends "res://npcs/npc.gd"

@export var resource_type: SocialResource.Type
@export var base_amount: int

func _ready():
	interaction_info.text = "-> %s" % SocialResource.name(resource_type)
	super._ready()

func interact(dlg):
	var dialog_name = ""
	match resource_type:
		SocialResource.Type.Jokes:
			dialog_name = "QuickJokes"
		SocialResource.Type.SobStories:
			dialog_name = "QuickSobs"
	
	dlg.get_node(dialog_name).start(self, active_player)

func handle_success():
	pass
	
func grant_item(num):
	active_player.add_resources({resource_type: num * base_amount})
	
func handle_fail():
	pass
