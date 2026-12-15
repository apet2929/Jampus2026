extends RigidBody2D
class_name Gift2

var holder: Node2D
@export var camera: Camera2D

func picked_up(by: Node2D):
	print("Gift picked up by" + str(by))
	#self.call_deferred("do_freeze")
	holder = by

func shoot(impulse: Vector2):
	self.apply_central_impulse(impulse)
	camera.target = self
	holder = null
	await get_tree().create_timer(5.0).timeout
	
	if camera.target == self:
		Globals.reset_camera.emit()

func do_freeze():
	self.freeze = true
	$CollisionShape2D.disabled = true
	self.visible = false

func do_unfreeze():
	self.freeze = false
	self.visible = true
	#$CollisionShape2D.disabled = false
