extends RigidBody2D

#
#@export var max_speed: float = 600.0
#@export var acceleration: float = 100
#@export var friction: float = 5.0
#@export var torque: float = 100
#
#var last_vel = Vector2.ZERO
#
## Called when the node enters the scene tree for the first time.
#func _ready() -> void:
#	pass # Replace with function body.
#
#
#func _process(delta: float) -> void:
#	var input_rotation = Input.get_axis("ui_left", "ui_right")
#	var throttle = Input.get_axis("ui_up", "ui_down")
#	var t = torque * delta * input_rotation
#	self.apply_torque(t)
#	var f = throttle * acceleration * delta * Vector2.from_angle(self.rotation)
#	self.apply_central_force(f)
#	print(t)
#	print(f)
#	print(self.linear_velocity)



# We can adjust this in the Inspector to change how fast the ship accelerates.
@export var thrust_power: float = 500.0
@export var turn_power: float = 20000

func _physics_process(delta):
	# Create a force vector that starts at zero each frame.
	var force = 0
	var torque = 0

	# Check for input and add to the force vector.
	# In Godot 2D, negative Y is UP.
	if Input.is_action_pressed("ui_up"):
		force += 1
	if Input.is_action_pressed("ui_down"):
		force -= 1
	if Input.is_action_pressed("ui_left"):
		torque -= 1
	if Input.is_action_pressed("ui_right"):
		torque += 1
		
	# We normalize the vector so that moving diagonally isn't faster.
	# Then we multiply by our thrust power to give it strength.
	var cf = force * thrust_power * Vector2.from_angle(self.rotation)
	var t = torque * turn_power
	
	print(t)
	# Apply the final force to the center of the body.
	apply_central_force(cf)
	apply_torque(t)
