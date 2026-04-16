extends Node3D

const speed := 10
const rotate_speed := 3
var team := 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_pressed("forward"):
		position += (to_global(Vector3(0,0,-1))-position)*delta*speed
	if Input.is_action_pressed("backward"):
		position += (to_global(Vector3(0,0,1))-position)*delta*speed
	if Input.is_action_pressed("left"):
		position += (to_global(Vector3(-1,0,0))-position)*delta*speed
	if Input.is_action_pressed("right"):
		position += (to_global(Vector3(1,0,0))-position)*delta*speed
	if Input.is_action_pressed("rotate_left"):
		rotation.y += -1*delta*rotate_speed
	if Input.is_action_pressed("rotate_right"):
		rotation.y += 1*delta*rotate_speed
	
#moves the focus point to be on the highest point above it and makes sure the camera is looking at it
	position.y = get_node("RayCast3D").get_collision_point().y
	$Camera3D.look_at(position)
