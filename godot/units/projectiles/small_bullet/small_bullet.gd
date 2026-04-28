extends RigidBody3D

var damage := 0

func _on_body_entered(body: Node) -> void:
	if body.has_method("take_damage"):
		body.take_damage(damage)

func _on_timer_timeout() -> void:
	self.queue_free()
