extends RigidBody2D

var dead = false
signal hit
func _ready() -> void:
	self.body_entered.connect(_on_body_entered)

func _on_body_entered(_other) -> void:
	if !dead:
		dead = true
		if randi_range(0, 20) == 0 or true:
			$CPUParticles2D.color = Color.YELLOW
		$CPUParticles2D.emitting = true
		Globals.score += 10
		$Snowman.visible = false
		await get_tree().create_timer(0.4).timeout
		queue_free()
