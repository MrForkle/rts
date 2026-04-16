extends PanelContainer

var last_selected_units
var selected_units_names := []
var selected_units_names_dict := {}

func _ready() -> void:
	get_tree().get_root().get_node("main").connect("selected_group_updated",display_new_selected_units)

func display_new_selected_units():
	var selected_units = get_tree().get_nodes_in_group("selected")
	if last_selected_units != selected_units:
		last_selected_units = selected_units
		selected_units_names = []
		selected_units_names_dict = {}
		for unit in get_tree().get_nodes_in_group("selected"):
			selected_units_names.append(unit.properties["display_name"])
		print(selected_units_names)
		for unit in selected_units_names:
			if unit in selected_units_names_dict:
				selected_units_names_dict[unit] += 1
			else:
				selected_units_names_dict[unit] = 1
		for child in get_node("VBoxContainer").get_children():
			child.queue_free()
		for unit in selected_units_names_dict:
			print(unit)
			var new_label = Label.new()
			new_label.text = unit + ": " + str(selected_units_names_dict[unit])
			get_node("VBoxContainer").add_child(new_label)
