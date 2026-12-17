extends TextureRect

@export var lines: Array[AudioStream]
@export var trigger_signal: String
@export_range(0.0, 1.0) var prob: float = 1.0

func _ready() -> void:
	$AnimationPlayer.animation_set_next("popup", "popdown")
	Signal(Globals, trigger_signal).connect(on_trigger)

func popup():
	$AnimationPlayer.play("popup")

func on_trigger(_arg):
	popup()
	play_random_line()

func play_random_line():
	var line = lines.pick_random()
	$AudioStreamPlayer.stream = line
	$AudioStreamPlayer.play(0)

func cancel():
	if $AudioStreamPlayer.playing:
		$AudioStreamPlayer.playing = false
		$AnimationPlayer.play("popdown")
