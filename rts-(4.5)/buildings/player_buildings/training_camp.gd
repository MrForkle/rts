extends StaticBody3D

var actions = {
	"spawn_grunt" : {
		"display_name" : "Train Grunt",
		"function" : spawn_unit
	}
}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func spawn_unit(unit):
	pass
