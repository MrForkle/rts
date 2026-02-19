extends Node

@warning_ignore("unused_signal")
signal selected_group_updated

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$gui_parent.add_child(load("uid://cwl2s6wqnn8oo").instantiate())

func spawn_unit(unit_id,position):
	var unit = load(unit_id)
	unit = unit.instantiate()
	unit.position = position
	$map_parent.get_child(0).get_node("internal_environment/units").add_child(unit)
