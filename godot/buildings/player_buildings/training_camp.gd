extends StaticBody3D

var actions = {
	"spawn_grunt" : {
		"display_name" : "Train Grunt",
		"function" : spawn_grunt
	}
}

func spawn_grunt(unit):
	get_tree().get_root().get_node("main").spawn_unit(unit,$spawnpoint.global_position)

func select():
	add_to_group("selected")
	print("selected")
	$selection_ring.show()

func deselect():
	remove_from_group("selected")
	$selection_ring.hide()
