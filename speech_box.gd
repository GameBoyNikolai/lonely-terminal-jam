extends Control

func say(message):
	self.show()
	$MarginContainer/Label.text = message
