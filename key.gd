extends Node3D

@export var pickup_message: String


func _on_area_3d_body_entered(body):
	if body.is_in_group("player"):
		body.pick_up_key()
		self.queue_free()
