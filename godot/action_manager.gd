extends Node

func get_position():
	return Vector3(0,0,0)

func apply_action(action):
	var add
	if Input.is_action_pressed("shift"):
		add = true
	else:
		add = false
	get_tree().call_group("selected","add_action",action,add)
	add_child(action)
