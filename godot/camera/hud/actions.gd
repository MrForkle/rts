extends Control

var usable_actions := []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_tree().get_root().get_node("main").connect("selected_group_updated",update_usable_actions)

func update_usable_actions():
	return
	@warning_ignore("unreachable_code")
	usable_actions = []
	for selectable in get_tree().get_nodes_in_group("selected"):
		for action in selectable.actions:
			if selectable.actions[action] not in usable_actions:
				usable_actions.append(selectable.actions[action])
	usable_actions.sort()
	for node in $PanelContainer/HBoxContainer.get_children():
		node.queue_free()
	for action in usable_actions:
		var button = Button.new()
#		button.text = action["display_name"]
#		button.set_script("uid://cxsys637yrpnh")
#		button.target_action = action["function"]
		$PanelContainer/HBoxContainer.add_child(button)
