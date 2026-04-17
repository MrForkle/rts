extends Camera3D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func shoot_ray(target,mask = 1):
	var ray_length = 1000
	var from = project_ray_origin(target)
	var to = from + project_ray_normal(target) * ray_length
	var space = get_world_3d().direct_space_state
	var ray_query = PhysicsRayQueryParameters3D.new()
	ray_query.collision_mask = mask
	ray_query.from = from
	ray_query.to = to
	var raycast_result = space.intersect_ray(ray_query)
	if raycast_result.is_empty(): return
	return raycast_result

func _input(event):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_RIGHT:
			if event.pressed:
				var target_position = shoot_ray(get_viewport().get_mouse_position())["position"]
				var action = move_action.new()
				action.team = get_parent().team
				action.target_position = target_position
				get_tree().get_root().get_node("main/action_manager").apply_action(action)
