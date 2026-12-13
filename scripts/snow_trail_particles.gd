extends CPUParticles2D

@export var player: Node2D

func _process(_delta: float) -> void:
	self.global_position = player.global_position
	self.global_rotation = player.global_rotation
	
