extends Node2D

@export var anchor_point: Node2D
@export var max_rope_length = 100.0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$DistanceConstraint.anchor_point = anchor_point
	$DistanceConstraint.max_length = max_rope_length
	$DistanceConstraint.ball = self


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$Rope.points[1] = anchor_point.global_position - self.global_position
