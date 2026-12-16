extends Sprite2D

signal gift_picked_up(gift)

var held_gift: Gift2 = null

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	self.visible = false
	
func _process(_delta: float) -> void:
	if held_gift and !held_gift.is_inside_tree():
		held_gift = null

func on_collide(with):
	if held_gift == null and is_instance_of(with, Gift2):
		self.held_gift = with
		self.gift_picked_up.emit(with)
		self.visible = true
		print("PickUpGift: Gift picked up " + str(with))
		held_gift.picked_up(self)
		var pin: PinJoint2D = $ShootFrom
		pin.node_b = held_gift.get_path()
		held_gift.global_position = $ShootFrom.global_position

func shoot_gift(impulse: Vector2):
	if held_gift:
		$ShootFrom.node_b = ^"" # unset node_b
		print("gift: " + str(held_gift.global_position) + " me: " + str(self.global_position))
		held_gift.shoot(impulse)
		self.visible = false
		await get_tree().create_timer(0.05).timeout
		print("gift: " + str(held_gift.global_position) + " me: " + str(self.global_position))
		await get_tree().create_timer(0.5).timeout
		held_gift = null
