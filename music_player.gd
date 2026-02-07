extends Node3D

enum TransitionState {
	None,
	FadeToDialog,
	FadeToMain,
}

var state: TransitionState = TransitionState.None

func _ready():
	$Ambiance/AnimationPlayer.play("fade_in")
	
	AudioServer.set_bus_volume_db(0, -10)
	
func start_dialog():
	$Ambiance/AnimationPlayer.play("fade_out")
	$Dialog/AnimationPlayer.play("fade_in")
	
func end_dialog():
	$Ambiance/AnimationPlayer.play("fade_in")
	$Dialog/AnimationPlayer.play("fade_out")
