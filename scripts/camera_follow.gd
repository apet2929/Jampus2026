extends Camera2D

@export var target: Node2D

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	if target:
		self.global_position = target.global_position
