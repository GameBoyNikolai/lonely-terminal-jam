extends Control

# Called when the node enters the scene tree for the first time.
func _ready():
	for child in get_children():
		child.hide()
		pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if visible and Input.is_action_just_pressed("exit"):
		for child in self.get_children():
			if child.visible and child.has_method("finish"):
				child.finish()


func start(npc, player, style):
	if style == "TestJokes":
		$TestJokes.start(npc, player)
	elif style == "QuickJokes":
		$QuickJokes.start(npc, player)
	elif style == "TakeJokes":
		$TakeJokes.start(npc, player)
