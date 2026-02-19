extends PanelContainer

func _ready() -> void:
	show()

func _on_load_map_button_pressed() -> void:
	hide()
	get_parent().get_node("game_name").hide()
	get_parent().get_node("load_level_menu").show()

func _on_exit_button_pressed() -> void:
	get_tree().quit()
