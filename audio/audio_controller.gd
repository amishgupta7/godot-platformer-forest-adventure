extends Node2D

@export var mute: bool = false
# Called when the node enters the scene tree for the first time.
func _ready():
	if not mute:
		playMusic()

func playMusic():
	if not mute:
		$Music.play()

func play_jump() -> void:
	if not mute:
		$Jump.play()
		
func play_end_level() -> void:
	if not mute:
		$Music.stop()
		$EndLevel.play()

func stopMusic():
	$Music.stop()
