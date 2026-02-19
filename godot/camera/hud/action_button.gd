extends Button

var target_action := ""

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	connect("pressed",apply_action)

func apply_action():
	pass
