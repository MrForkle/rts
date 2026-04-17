class_name move_action extends Node

var target_position : Vector3
var navigation_agents := []
var display_name : String = "move"
var executing := false
var owner_units := []
var team := 0

func apply():
	executing = true
	for agent in navigation_agents:
		agent.set_target_position(target_position)

func _process(_delta: float) -> void:
	for agent in navigation_agents:
		if executing:
			if agent.is_navigation_finished():
				print("next_action")
				agent.get_parent().action_completed()
