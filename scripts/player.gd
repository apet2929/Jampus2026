extends Node2D

@onready var gift_scene = preload("res://scenes/physics_gift.tscn")
@export var shoot_power = 120
@export var camera: Camera2D

func _ready() -> void:
	Globals.gift_picked_up.connect(self.gift_picked_up)
	Globals.gift_collected.connect(self.gift_collected)
	Globals.reset_camera.connect(self.reset_camera)

func gift_picked_up(gift):
	pass

func gift_collected(_gift):
	print("Gift collected!")
	reset_camera()
	
func reset_camera():
	camera.target = $Sleigh

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("ui_accept"):
		shoot_gift()
		
	update_ropes()
		
func shoot_gift():
	var impulse: Vector2 = Vector2.from_angle($Sleigh.rotation + PI/2.0) * shoot_power
	%GiftHandler.shoot_gift(impulse)
	
func update_ropes():
	var r1 = $Line2D
	var r2 = $Line2D2
	r1.set_point_position(0,$Sleigh.position)
	r1.set_point_position(1,$Segment1.position)
	r1.set_point_position(2,$Segment2.position)
	r2.set_point_position(0,$Sleigh.position)
	r2.set_point_position(1,$Segment3.position)
	r2.set_point_position(2,$Segment4.position)
