extends PanelContainer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_button_pressed() -> void:
	get_parent().hide()
	var test_map = load("res://maps/test_map.tscn")
	test_map = test_map.instantiate()
	get_tree().get_root().get_node("main/map_parent").add_child(test_map)
