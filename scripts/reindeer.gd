extends RigidBody2D

# 3 knobs and dials here:
# Reindeer mass vs player mass 
# Force and torque in proportion to above
# Linear and Angular Dampening for sleigh and reindeer
# Higher dampening -> higher max force & torque, flatter movement
# Lower dampening -> more fluid, dynamic, and chaotic. prone to blowing up  

# I saw nothing, so I added more force
# I saw the force still wasn't doing much, so I decreased the mass
# Even with too much force, 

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
