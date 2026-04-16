extends unit_base

var properties := {
	"display_name" : "Grunt"
}

var usable_actions := [
	move_action.new()
]

func _ready() -> void:
	navigation_agent = get_node("NavigationAgent3D")
	$selection_ring.hide()
