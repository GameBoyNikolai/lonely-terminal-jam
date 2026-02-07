extends Label3D

@onready var original_pos = self.position

var acc = 0

func _process(delta):
	acc += delta
	self.position = original_pos + Vector3(0, 0.1 * sin(acc), 0)
