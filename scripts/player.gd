extends Node2D

var held_gift: Gift = null
@export var shoot_power = 120

func _ready() -> void:
	Globals.gift_picked_up.connect(self.gift_picked_up)

func gift_picked_up(area_gift):
	if self.held_gift == null:
		self.held_gift = area_gift.get_parent()

func _process(delta: float) -> void:
	if self.held_gift:
		held_gift.area_gift.transform = %HeldGiftLoc.transform
		held_gift.physics_gift.transform = %HeldGiftLoc.transform
	
	if Input.is_action_just_pressed("ui_accept"):
		shoot_gift()
		
func shoot_gift() -> void:
	if held_gift:
		var v: Vector2 = Vector2.from_angle($Sleigh.rotation + PI/2.0) * shoot_power
		held_gift.shoot(v)
		self.held_gift = null
	
