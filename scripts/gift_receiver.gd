extends Area2D

func _ready() -> void:
	self.body_entered.connect(gift_collected)
	
func gift_collected(gift: Gift2):
	print("Gift collected by gift_receiver")
	Globals.gift_collected.emit(gift)
