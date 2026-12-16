@tool
extends Sprite2D

@export var animation_offset: float
func _ready() -> void:
	$AnimationPlayer.play("gallop")
	$AnimationPlayer.seek(animation_offset)
