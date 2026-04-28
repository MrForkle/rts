class_name unit_base extends RigidBody3D

var action_list := []
var targets := []
var physics_delta: float
@export var max_velocity := 10
@export var movement_speed := 4.0
@export var max_health := 100
var current_health := 0
var navigation_agent : NavigationAgent3D
var team := 0

func _ready() -> void:
	#setup
	current_health = max_health
	navigation_agent = get_node("NavigationAgent3D")
	$selection_ring.hide()
	navigation_agent.velocity_computed.connect(Callable(_on_velocity_computed))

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

func add_action(action,add):
	var call_action = false
	if action_list == [] or add == false:
		call_action = true
	action.owner_units.append(self)
	if add:
		action_list.append(action)
	else:
		for old_action in action_list:
			old_action.owner_units.erase(self)
			if old_action.display_name == "move":
				old_action.navigation_agents.erase(navigation_agent)
		action_list = [action]
	print(action_list)
	if call_action:
		call_next_action()

func call_next_action():
	var action = action_list[0]
	if action.display_name == "move":
		action.navigation_agents.append(navigation_agent)
	action.apply()

func action_completed():
	print("calling")
	action_list.pop_at(0)
	if action_list == []:
		print("action list empty")
		return
	call_next_action()

func take_damage(amount):
	#apply modifiers
	
	current_health -= amount
