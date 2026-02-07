extends Node2D

@export var left: Sprite2D
@export var right: Sprite2D

var direction = 1

signal finished

# Called when the node enters the scene tree for the first time.
func _ready():
	$Arrow.position.x = left.position.x
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if visible:
		$Arrow.position.x += direction * delta * 300
		
		if $Arrow.position.x >= right.position.x:
			direction = -direction
		if $Arrow.position.x < left.position.x:
			direction = -direction
			
		if Input.is_action_just_pressed("interact"):
			if $Arrow.position.x > $Green.position.x - 16 and $Arrow.position.x < $Green.position.x + 16:
				#_on_yes_pressed()
				finished.emit(true)
				self.hide()


func start():
	self.show()
	
	var range = (right.position.x - left.position.x) / 32
	$Green.position.x = left.position.x + randi_range(0, range) * 32
