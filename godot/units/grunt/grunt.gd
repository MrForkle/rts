extends RigidBody3D

@export var movement_speed: float = 4.0
@onready var navigation_agent: NavigationAgent3D = get_node("NavigationAgent3D")
var action_list := []
var physics_delta: float
var max_velocity := 10
var properties := {
	"display_name" : "Grunt"
}

var actions := {
	"move" : move_action.new()
}

func _ready() -> void:
	$selection_ring.hide()
	navigation_agent.velocity_computed.connect(Callable(_on_velocity_computed))
	actions["move"].apply(Vector3(0,0,0),navigation_agent)

func _physics_process(delta):
	# Save the delta for use in _on_velocity_computed.
	physics_delta = delta
	# Do not query when the map has never synchronized and is empty.
	if NavigationServer3D.map_get_iteration_id(navigation_agent.get_navigation_map()) == 0:
		return
	if navigation_agent.is_navigation_finished():
		return
	var next_path_position: Vector3 = navigation_agent.get_next_path_position()
	var new_velocity: Vector3 = global_position.direction_to(next_path_position) * movement_speed
#	if linear_velocity.length() >= max_velocity:
#		return
#	apply_central_force(new_velocity*1000)
	if navigation_agent.avoidance_enabled:
		navigation_agent.set_velocity(new_velocity)
	else:
		_on_velocity_computed(new_velocity)

func _on_velocity_computed(safe_velocity: Vector3) -> void:
	global_position = global_position.move_toward(global_position + safe_velocity, physics_delta * movement_speed)

func select():
	add_to_group("selected")
	$selection_ring.show()

func deselect():
	remove_from_group("selected")
	$selection_ring.hide()

func apply_action(action):
	var call_next_action = false
	if action_list == []:
		call_next_action = true
	print(action)
	if action not in action_list:
		return
	print(action_list)
	if call_next_action:
		action_completed()

func action_completed():
	if action_list == []:
		return
	var action = action_list[0]
	print("calling" + str(action))
	
	call(action_list[action["name"]]["function"],action["args"])
