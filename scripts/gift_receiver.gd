extends Area2D

func _ready() -> void:
	self.body_entered.connect(gift_collected)
	
func gift_collected(gift: PhysicsBody2D):
	var g = gift.get_parent()
	Globals.gift_collected.emit(g)
	print(gift)
	print(g)
