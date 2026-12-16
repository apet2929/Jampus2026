extends Node

@export var particles: CPUParticles2D

# Connect hit detector signal to this method
func on_hit():
	if !get_parent().dead:
		print("emitting!")
		particles.emitting = true
