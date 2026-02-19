class_name move_action extends Node

var add : bool
var position : Vector3
var navigation_agent : NavigationAgent3D

func apply(movement_target: Vector3,navigation_agent):
	navigation_agent.set_target_position(movement_target)
