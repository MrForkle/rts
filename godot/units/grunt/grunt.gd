extends unit_base

var reloaded := true
var bullet := preload("uid://cbg74faprvwyp")

@export var properties := {
	"display_name" : "Grunt",
	
	"weapon_properties" : {
		"gun" : {
			"path" : null,
			"reload_time" : 1.0,
			"damage" : 10.0,
			"speed" : 1000
		}
	}
}

var usable_actions := [
	move_action.new()
]

func _ready() -> void:
	super()
	properties["weapon_properties"]["gun"]["path"] = get_node("weapons/gun")
	navigation_agent = get_node("NavigationAgent3D")
	$selection_ring.hide()

func _on_gun_timeout() -> void:
	reloaded = true
	fire()

func determine_target():
	return targets[0]
	#add prioritization later


func _on_gun_range_body_entered(body: Node3D) -> void:
	targets.append(body)
	fire()


func _on_gun_range_body_exited(body: Node3D) -> void:
	targets.pop_at(targets.find(body))

func fire():
	var weapon = properties["weapon_properties"]["gun"]
	print("shooting")
	var bullet_instantiated = bullet.instantiate()
	reloaded = false
	weapon.path.get_node("gun_timer").start()
	bullet_instantiated.linear_velocity = linear_velocity
	
	var spawn_point :Vector3 = weapon["path"].get_node("bullet_spawn_point").global_position
	var target_position :Vector3 = weapon["path"].get_node("bullet_spawn_point/target").global_position
	
	var direction = (target_position - spawn_point).normalized()
	bullet_instantiated.linear_velocity += direction * weapon["speed"]
	bullet_instantiated.position = spawn_point
	#get_tree().get_root().add_child(bullet_instantiated)
