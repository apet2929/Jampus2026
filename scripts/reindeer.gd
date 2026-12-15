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

# This will fuck up the audio if it's not roughly accurate
# If in doubt, do what feels right
@export var estimate_max_speed = 150.0
@export var gallop_pitch_scale_curve: Curve # |speed| (0-1) -> playback speed of gallop
@export var gallop_volume_curve: Curve # |speed| (0-1) -> volume of gallop

# TODO add more audio tweaks

# TODO: Make not framerate dependent
func _physics_process(delta):
	# Create a force vector that starts at zero each frame.
	var force = 0
	var torque = 0

	# Check for input and add to the force vector.
	# In Godot 2D, negative Y is UP.
	if Input.is_action_pressed("ui_up"):
		force += 1
	if Input.is_action_pressed("ui_down"):
		if self.linear_velocity.length() > estimate_max_speed / 10 and \
			self.linear_velocity.normalized() \
				.dot(Vector2.from_angle(self.rotation)) > 0.5: # velocity relatively inline
			force -= 1
		else:
			print("Out of line")
	if Input.is_action_pressed("ui_left"):
		torque -= 1
	if Input.is_action_pressed("ui_right"):
		torque += 1
	
	# We normalize the vector so that moving diagonally isn't faster.
	# Then we multiply by our thrust power to give it strength.
	var cf = force * thrust_power * Vector2.from_angle(self.rotation) 
	
	var f = force
	if f == 0:
		f = 0.3
	var t = torque * turn_power * f
	
	#print(t)
	# Apply the final force to the center of the body.
	apply_central_force(cf)
	apply_torque(t)
	
	if linear_velocity.length() > 30.0:
		set_gallop_pitch_scale()
		set_gallop_volume()
		
		$TurningAudio.playing = false
		if $GallopAudio.playing == false:
			$GallopAudio.play()
		
	else:
		$GallopAudio.playing = false
		if torque != 0:
			if $TurningAudio.playing == false:
				$TurningAudio.play()
	
func set_gallop_pitch_scale():
	# based on velocity, roughly
	var norm = linear_velocity.length() / estimate_max_speed
	
	# cant speed up audio without shifting pitch, but can shift pitch without changing speed
	var tempo_scale = self.gallop_pitch_scale_curve.sample(norm) 
	var pitch_scale = 1.0 / tempo_scale # speed up by x (with pitch shift) -> need to inverse pitch shift without slowing down
	$GallopAudio.pitch_scale = tempo_scale # speed up/slow down audio
	# inverse pitch shift
	var gallop_bus_idx = AudioServer.get_bus_index("Gallop")
	#print([norm, tempo_scale, $GallopAudio.playing])
	var pitch_shift: AudioEffectPitchShift = AudioServer.get_bus_effect(gallop_bus_idx, 0)
	pitch_shift.pitch_scale = pitch_scale

func set_gallop_volume():
	var norm = linear_velocity.length() / estimate_max_speed
	$GallopAudio.volume_db = self.gallop_volume_curve.sample(norm)


func _on_body_entered(body: Node) -> void:
	print("Gift body entered by: " + str(body))
