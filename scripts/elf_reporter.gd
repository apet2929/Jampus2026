extends TextureRect

@export var lines: Array[AudioStream]
@export_range(0.0, 1.0) var prob: float = 1.0

func _ready() -> void:
	$AnimationPlayer.animation_set_next("popup", "popdown")

func popup():
	$AnimationPlayer.play("popup")

func on_trigger():
	if randf() < prob:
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
