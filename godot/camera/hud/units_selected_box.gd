extends PanelContainer

var last_selected_units
var selected_units_names := []

func _ready() -> void:
	pass
	#get_tree().get_root().get_node("main").connect("selected_group_updated",display_new_selected_units)

func display_new_selected_units():
	return
	@warning_ignore("unreachable_code")
	var selected_units = get_tree().get_nodes_in_group("selected")
	if last_selected_units != selected_units:
		last_selected_units = selected_units
		for unit in get_tree().get_nodes_in_group("selected"):
			selected_units_names.append(unit.properties["display_name"])
	for unit in selected_units_names:
		pass
