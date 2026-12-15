extends Node

func _ready() -> void:
	$GameTimer.timeout.connect(self.game_over)
	

func game_over():
	Globals.game_over.emit()
