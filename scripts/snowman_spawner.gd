extends Node

@onready var snowman_scene = preload("res://scenes/snowman.tscn")
func _ready() -> void:
	$Timer.timeout.connect(self.spawn_new)
	
func spawn_new():
	var pos = $SpawnPositions.get_children().pick_random()
	var s = snowman_scene.instantiate()
	get_parent().add_child(s)
	s.global_position = pos.global_position
