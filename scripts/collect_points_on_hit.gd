extends Node

@export var points_amount = 10

# Connect hit detector signal to this method
func on_hit(_arg):
	Globals.points += points_amount
