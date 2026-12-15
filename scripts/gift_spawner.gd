extends Node

@onready var spawn_points = $GiftSpawnPoints
@onready var gifts = $Gifts
@onready var gift_scene = preload("res://scenes/gift.tscn")

func _ready() -> void:
	$SpawnTimer.timeout.connect(self.spawn_new_gift)
	Globals.gift_collected.connect(self.gift_collected)

func spawn_new_gift():
	var g = gift_scene.instantiate()
	self.gifts.add_child(g)
	var spawn_positions = spawn_points.get_children()
	var spawn_pos = spawn_positions.pick_random()
	g.global_position = spawn_pos.global_position

func gift_collected(gift: Gift2):
	$Gifts.remove_child(gift)
	print("Gift collected!")
