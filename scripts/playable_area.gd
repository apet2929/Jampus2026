extends Area2D

func _ready() -> void:
	self.body_exited.connect(on_gift_left)
	
func on_gift_left(gift: Gift2):
	Globals.gift_failed.emit(gift)
	gift.queue_free()
