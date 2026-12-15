class_name Gift
extends Node

@onready var physics_gift: RigidBody2D = $PhysicsGift # layer 9
@onready var area_gift: Area2D = $AreaGift # layer 10 

func _ready() -> void:
	physics_gift.visible = false
	area_gift.visible = true
	area_gift.body_entered.connect(gift_picked_up)


func gift_picked_up(by: PhysicsBody2D):
	print("Gift picked up by" + str(by))
	Globals.gift_picked_up.emit(self)

func shoot(vel: Vector2):
	physics_gift.visible = true
	physics_gift.linear_velocity = vel
	physics_gift.transform = area_gift.transform
	area_gift.visible = false

func _process(delta: float) -> void:
	#if Input.is_action_just_pressed("ui_accept"):
	#	shoot(Vector2(120, 0))

	var pg = physics_gift
	if pg.visible and pg.linear_velocity.length() < 1:
		area_gift.visible = true
		area_gift.transform = pg.transform
		physics_gift.visible = false
		physics_gift.linear_velocity *= 0
