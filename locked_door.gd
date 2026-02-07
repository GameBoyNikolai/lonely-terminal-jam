extends Node3D

var opened = false

func _process(delta):
	if $Label3D.visible:
		if Input.is_action_just_pressed("interact"):
			opened = true
			position.y += 0.7
			$Label3D.hide()

func _on_area_3d_body_entered(body):
	if body.is_in_group("player") and body.has_key and not opened:
		$Label3D.show()


func _on_area_3d_body_exited(body):
	if body.is_in_group("player"):
		$Label3D.hide()
