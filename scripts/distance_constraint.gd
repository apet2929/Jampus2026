extends Node

class_name DistanceConstraint2D

@export var anchor_point: Node2D
@export var ball: RigidBody2D
@export var max_length = 100.0
@export var tension_force = 1.0
var pulling = false

func _physics_process(delta):
	var anchor_pos = anchor_point.global_position
	var ball_pos = ball.global_position
	var anchor_to_ball = ball_pos - anchor_pos

	if anchor_to_ball.length() >= max_length:
		# Compute constraint (position)
		var constrained_pos = anchor_pos + anchor_to_ball.limit_length(max_length)
		# Compute constraint (velocity)
		var proj_vel = ball.linear_velocity.project(anchor_to_ball)
		var constrained_vel = ball.linear_velocity - proj_vel

		# Apply constraint
		ball.global_position = constrained_pos
		ball.linear_velocity = constrained_vel
		ball.rotation = anchor_to_ball.angle() + PI
		pulling = true
	else:
		pulling = false
