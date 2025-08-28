extends Node
@onready var levelCompleted = $CanvasLayer/LevelCompleted

func _ready():
	Events.level_completed.connect(show_level_completed)

func show_level_completed():
	levelCompleted.show()
	get_tree().paused = true
	AudioController.stopMusic()
	AudioController.play_end_level()
