extends Control

var labels: Array[Label] = []

# Called when the node enters the scene tree for the first time.
func _ready():
	for i in range(SocialResource.Type.Count):
		if i == 0:
			labels.append($HBoxContainer/ResourceCount)
		else:
			var new_label = $HBoxContainer/ResourceCount.duplicate()
			$HBoxContainer.add_child(new_label)
			labels.append(new_label)
			
		labels[i].text = "%s: %d" % [SocialResource.name(i), 0]
		labels[i].hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if $Retry.visible or $Win.visible:
		if Input.is_action_just_pressed("interact"):
			get_tree().reload_current_scene()


func _on_player_inventory_changed(inventory):
	for resource_type in range(SocialResource.Type.Count):
		labels[resource_type].text = "%s: %d" % [SocialResource.name(resource_type), inventory.resources[resource_type]]
		
		if inventory.resources[resource_type] > 0:
			labels[resource_type].show()

func _on_player_energy_changed(energy_level):
	var percent = energy_level / 100.0
	$EnergyBar/Control/Energy.set_scale(Vector2(percent, 1))
	
	if energy_level == 0:
		$Retry.show()
	
