extends PanelContainer

var last_selected_units
var selected_units_names := []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	return
	@warning_ignore("unreachable_code")
	var selected_units = get_tree().get_nodes_in_group("selected")
	if last_selected_units != selected_units:
		last_selected_units = selected_units
		for unit in get_tree().get_nodes_in_group("selected"):
			selected_units_names.append(unit.properties["display_name"])
	for unit in selected_units_names:
		pass
