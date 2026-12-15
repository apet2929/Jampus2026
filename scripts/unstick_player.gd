extends Node

@export var body: RigidBody2D
@export var unstick_targets: Array[PhysicsBody2D] = []

var stuck_timer = 0

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var test_collide = body.move_and_collide(Vector2.ZERO, true)
	if test_collide != null:
		stuck_timer += delta
	
	if stuck_timer > 5.0:
		print("Unsticking player!")
		stuck_timer = 0
		unstick()
		
func unstick():
	for b in unstick_targets:
		b.set_collision_layer_value(2, false)
	
	await get_tree().create_timer(0.4).timeout
	
	for b in unstick_targets:
		b.set_collision_layer_value(2, true)
	
