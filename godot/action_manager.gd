extends Node

func get_position():
	return Vector3(0,0,0)

func apply_action(action,action_args = []):
	print(action)
	if Input.is_action_pressed("shift"):
		action.add = true
	else:
		action.add = false
	get_tree().call_group("selected","apply_action",action)
