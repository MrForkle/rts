extends Control

@export var selection_box_color = Color(0.811, 0.833, 0.828, 0.3)
@onready var camera := get_parent().get_parent().get_node("Camera3D")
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
				end_pos = get_viewport().get_mouse_position()
				update_selection_box()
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
	if selection_rect.size.length() < 16:
		select_unit_at_mouse(end_pos)
		return
	
	if not Input.is_action_pressed("shift"):
		for selectable in get_tree().get_nodes_in_group("selected"):
			selectable.deselect()
		
	for selectable in get_tree().get_nodes_in_group("selectable"):
		var world_pos = selectable.global_transform.origin
		var screen_pos = camera.unproject_position(world_pos)
		if selection_rect.has_point(screen_pos):
			selectable.select()
	get_tree().get_root().get_node("main").emit_signal("selected_group_updated")

func select_unit_at_mouse(mouse_pos: Vector2) -> void:
	var from: Vector3 = camera.project_ray_origin(mouse_pos)
	var normal: Vector3 = camera.project_ray_normal(mouse_pos)
	
	var space_state: PhysicsDirectSpaceState3D = camera.get_world_3d().direct_space_state
	var query: PhysicsRayQueryParameters3D = PhysicsRayQueryParameters3D.create(from, from + normal * 1000)
	query.collide_with_areas = true
	
	var result: Dictionary = space_state.intersect_ray(query)
	
	if not Input.is_action_pressed("shift"):
		for selectable in get_tree().get_nodes_in_group("selected"):
			selectable.deselect()
	
	if result:
		var hit_body: Node3D = result.get("collider")
		if hit_body and hit_body.is_in_group("selectable"):
			hit_body.select()
			
	get_tree().get_root().get_node("main").emit_signal("selected_group_updated")
