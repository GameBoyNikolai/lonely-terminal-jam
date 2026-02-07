extends "res://npcs/npc.gd"

func get_inputs():
	pass
	
func get_output():
	pass
	
func get_flavor_texts():
	return []
	
func _ready():
	super._ready()
	
	var input_names = ""
	for input in get_inputs():
		if !input_names.is_empty():
			input_names += " + "
		input_names += SocialResource.name(input)
	interaction_info.text = "%s -> %s" % [input_names, SocialResource.name(get_output()[0])]
	
func interact(dlg):
	var inputs = get_inputs()
	if not self.active_player.has_resources(inputs):
		self.on_fail()
		return
		
	var max = self.active_player.max_multiple(inputs)
	
	dialog_inst.get_node("Exchange").start(
		self, self.active_player,
		inputs,
		get_output(),
		max,
		10.0,
		20.0,
		get_flavor_texts(),
	)
	dialog_open = true
	
func grant_item(count):
	if count > 0:
		var inputs = get_inputs()
		for input in inputs:
			inputs[input] = -inputs[input] * count
			
		self.active_player.add_resources(inputs)
		
		var output = get_output()
		self.active_player.add_resources({output[0]: output[1] * count})
	elif count < 0:
		var inputs = get_inputs()
		for input in inputs:
			inputs[input] = inputs[input] * count
			
		self.active_player.add_resources(inputs)
	
	#if not self.active_player.has_resources(get_inputs()):
		#self.on_fail()
		#return

func handle_success():
	pass
