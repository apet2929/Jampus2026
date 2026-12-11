extends Node2D

func _process(delta: float) -> void:
	$Line2D.points[0] = $PinJoint2D.position
	$Line2D.points[1] = $PinJoint2D2.position
	$Line2D.points[2] = $PinJoint2D3.position
