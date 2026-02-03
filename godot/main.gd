extends Node


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$map_parent.add_child(load("uid://dnftc8r5rchjn").instantiate())

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func spawn_unit(unit_id,position):
	var unit = load(unit_id)
	unit = unit.instantiate()
	unit.position = position
	$map_parent.get_child(0).get_node("internal_environment/units").add_child(unit)
