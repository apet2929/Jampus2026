extends CharacterBody2D


@export var max_speed: float = 600.0
@export var acceleration: float = 1.5
@export var friction: float = 5.0

var last_vel = Vector2.ZERO

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var input_dir := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	var target_velocity := input_dir * max_speed
	var rate := acceleration if input_dir != Vector2.ZERO else friction

	velocity = velocity.lerp(target_velocity, clamp(rate * delta, 0.0, 1.0))
	move_and_slide()
	self.rotation += Vector2.from_angle(self.rotation).angle_to(self.velocity) * 0.3
	
	
