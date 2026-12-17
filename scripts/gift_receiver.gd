extends Area2D
class_name GiftReceiver

var _active = false
func _ready() -> void:
	self.body_entered.connect(gift_collected)
	set_active(false)

func gift_collected(gift: Gift2):
	if _active:
		print("Gift collected by gift_receiver")
		Globals.gift_collected.emit(gift)
		self.set_active(false)
		$Confetti.emitting = true

func set_active(active):
	$Sprite2D.visible = active
	self._active = active
