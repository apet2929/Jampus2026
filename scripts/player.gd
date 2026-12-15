extends Node2D

@onready var gift_scene = preload("res://scenes/physics_gift.tscn")
@export var shoot_power = 120

func _ready() -> void:
	Globals.gift_picked_up.connect(self.gift_picked_up)

func gift_picked_up(gift):
	pass

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_accept"):
		shoot_gift()
		
func shoot_gift():
	var impulse: Vector2 = Vector2.from_angle($Sleigh.rotation + PI/2.0) * shoot_power
	%GiftHandler.shoot_gift(impulse)
	
