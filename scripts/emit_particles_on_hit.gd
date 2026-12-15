extends Node

@export var particles: CPUParticles2D

# Connect hit detector signal to this method
func on_hit(_arg):
	particles.emitting = true
