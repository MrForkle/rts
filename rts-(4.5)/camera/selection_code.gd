extends Control

@export var selection_box_color = Color(0.811, 0.833, 0.828, 0.3)
@onready var camera := get_parent().get_parent().get_node("Camera3D")
@onready var selection_collision_shape := get_parent().get_parent().get_node("Camera3D/Area3D/CollisionShape3D")
@onready var selection_area3D := get_parent().get_parent().get_node("Camera3D/Area3D")
var dragging = false
var start_pos: Vector2
var end_pos: Vector2
var selection_rect: Rect2

func _ready():
	$ColorRect.color = selection_box_color
	$ColorRect.visible = false

func _input(event):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			if event.pressed:
				start_pos = get_viewport().get_mouse_position()
				dragging = true
				$ColorRect.visible = true
				$ColorRect.size = Vector2.ZERO
			else:
				dragging = false
				$ColorRect.visible = false
				select_bodies()
	elif event is InputEventMouseMotion and dragging:
		end_pos = get_viewport().get_mouse_position()
		update_selection_box()

func update_selection_box():
	selection_rect = Rect2(start_pos, end_pos - start_pos).abs()
	$ColorRect.position = selection_rect.position
	$ColorRect.size = selection_rect.size

func project_point_to_plane(point: Vector3, plane_origin: Vector3, plane_normal: Vector3) -> Vector3:
	var to_point = point - plane_origin
	var distance = to_point.dot(plane_normal)
	return point - plane_normal * distance

func select_bodies():
	
	if selection_rect.size == Vector2.ZERO:
		return
	
	for unit in get_tree().get_nodes_in_group("selected"):
		unit.remove_from_group("selected")
	
	var selection_box2d_points := []
	selection_box2d_points.append(selection_rect.position)
	selection_box2d_points.append(selection_rect.position + Vector2(selection_rect.size.x,0))
	selection_box2d_points.append(selection_rect.position + Vector2(0,selection_rect.size.y))
	selection_box2d_points.append(selection_rect.end)
	
	var new_selction_box3D_points := []
	for point in selection_box2d_points:
		new_selction_box3D_points.append(camera.project_ray_normal(point)*1000)
		
	
	for point in range(len(new_selction_box3D_points)):
		new_selction_box3D_points[point] = camera.to_local(new_selction_box3D_points[point])
	
	print(new_selction_box3D_points)
	
	for i in range(len(new_selction_box3D_points)):
		selection_collision_shape.shape.points[i+1] = new_selction_box3D_points[i]
	print(selection_collision_shape.shape.points)
	
	for body in selection_area3D.get_overlapping_bodies():
		if body.is_in_group("units"):
			body.select()
