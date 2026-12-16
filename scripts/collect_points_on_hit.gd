extends Node

@export var points_amount = 10

# Connect hit detector signal to this method
func on_hit():
	if !get_parent().dead:
		Globals.score += points_amount
