extends RichTextLabel

@export var timer: Timer
var max_time

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	max_time = timer.time_left


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var t = (timer.time_left / max_time) * 12
	text = "%d hours till Christmas" % int(t)
