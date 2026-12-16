extends Node

@export var tutorial = true
func _ready() -> void:
	$GameTimer.timeout.connect(self.game_over)
	Globals.tutorial_over.connect(tutorial_over)
	if tutorial:
		get_tree().paused = true

func tutorial_over():
	get_tree().paused = false
	$GameTimer.start()

func game_over():
	Globals.game_over.emit()

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("ui_text_backspace"):
		%ElfReporter.popup()
