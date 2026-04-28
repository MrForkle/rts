class_name move_action extends Node

var target_position : Vector3
var navigation_agents := []
var display_name : String = "move"
var executing := false
var owner_units := []

func apply():
	executing = true
	for agent in navigation_agents:
		agent.set_target_position(target_position)

func _process(_delta: float) -> void:
	if not executing:
		return
	
	var agents_to_remove = []
	print("actionating")
	for agent in navigation_agents:
			if agent.is_navigation_finished():
				print("next_action")
				agent.get_parent().action_completed()
				agents_to_remove.append(agent)
	
	for agent in agents_to_remove:
		navigation_agents.erase(agent)
	
	if navigation_agents == []:
		queue_free()
