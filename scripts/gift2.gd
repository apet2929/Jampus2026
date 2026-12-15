extends RigidBody2D
class_name Gift2

var holder: Node2D
@export var camera: Camera2D

func picked_up(by: Node2D):
	print("Gift picked up by" + str(by))
	self.call_deferred("do_freeze")
	holder = by

func shoot(inherited_vel: Vector2, impulse: Vector2):
	self.linear_velocity = inherited_vel
	self.call_deferred("do_unfreeze")
	self.holder = null
	print(impulse)
	self.apply_central_impulse(impulse)
	camera.target = self

func _process(delta: float) -> void:
	if holder != null:
		self.global_position = holder.global_position
		self.global_rotation = holder.global_rotation

func do_freeze():
	self.freeze = true
	$CollisionShape2D.disabled = true
	self.visible = false

func do_unfreeze():
	self.freeze = false
	self.visible = true
	$CollisionShape2D.disabled = false
