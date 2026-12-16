extends TextureRect

func _ready() -> void:
	$AnimationPlayer.animation_set_next("popup", "popdown")

func popup():
	$AnimationPlayer.play("popup")
	
