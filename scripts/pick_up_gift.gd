extends Sprite2D

signal gift_picked_up(gift)

var held_gift: Gift2 = null

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	self.visible = false

func on_collide(with):
	if held_gift == null and is_instance_of(with, Gift2):
		self.held_gift = with
		self.gift_picked_up.emit(with)
		self.visible = true
		print("PickUpGift: Gift picked up" + str(with))
		held_gift.picked_up(self)

func shoot_gift(impulse: Vector2):
	if held_gift:
		var inherited_velocity = get_parent().linear_velocity
		held_gift.global_position = $ShootFrom.global_position
		print(held_gift.global_position)
		held_gift.shoot(inherited_velocity, impulse)
		self.visible = false
		await get_tree().create_timer(0.5).timeout
		held_gift = null
