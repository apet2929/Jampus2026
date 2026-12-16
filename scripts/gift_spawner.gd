extends Node

@onready var gifts = $Gifts
@onready var gift_scene = preload("res://scenes/gift_2.tscn")
@export var camera: Camera2D

func _ready() -> void:
	Globals.gift_collected.connect(self.gift_collected)
	spawn_new_gift()

func spawn_new_gift():
	var g = gift_scene.instantiate()
	g.camera = camera
	self.gifts.add_child(g)
	var spawn_pos = $GiftSpawnPoints.get_children().pick_random()
	var target_receiver:GiftReceiver = $GiftReceivers.get_children().pick_random()
	target_receiver.set_active(true)
	g.global_position = spawn_pos.global_position

func gift_collected(gift: Gift2):
	$Gifts.remove_child(gift)
	print("Gift collected!")
	spawn_new_gift()
