extends Node3D
@export var player: CharacterBody3D
@export var portal_counterpart: Node3D
@export var cam: Camera3D
@export var colisions1: Area3D
@export var change_gravity: bool
#@export var colisions2: Area3D
var last_touch: int
var side : float
var last_side: float
var player_local_pos: Vector3
var player_last_pos: Vector3

func setup():
	player = get_tree().get_first_node_in_group("Player")
	
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	call_deferred("setup")
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	player_update()
	
	if (player.position - global_position).length() >= 30:
		hide()
	else:
		show()
	#camera_update()
	
func camera_update():
	player_local_pos = player.position - global_position
	player_local_pos = rot_axis_inv(player_local_pos, rotation)
	player_local_pos = rot_axis(player_local_pos, portal_counterpart.rotation)
	player_local_pos *= portal_counterpart.scale.y / scale.y
	#player_local_pos = Vector3(0,0,0)
	#print(player_local_pos)
	if player_local_pos.y == 100:
		print("hi")
	cam.position = (
		player_local_pos
		
	) + portal_counterpart.global_position
	#print(cam.position)
	
	#var cam_rot = rot_axis( Vector3(0,0,1), player.get_viewport().get_camera_3d().rotation + player.rotation)
	#cam_rot = rot_axis(cam_rot, -rotation)
	#cam_rot = rot_axis(cam_rot, portal_counterpart.rotation)
	
	cam.transform.basis = Basis()
	
	cam.rotate(Vector3(1,0,0), player.get_viewport().get_camera_3d().rotation.x)
	
	cam.rotate(Vector3(0,0,1), player.rotation.z)
	cam.rotate(Vector3(1,0,0), player.rotation.x)
	cam.rotate(Vector3(0,1,0), player.rotation.y)
	
	cam.rotate(Vector3(0,1,0), -rotation.y)
	cam.rotate(Vector3(1,0,0), -rotation.x)
	cam.rotate(Vector3(0,0,1), -rotation.z)
	
	cam.rotate(Vector3(0,0,1), portal_counterpart.rotation.z)
	cam.rotate(Vector3(1,0,0), portal_counterpart.rotation.x)
	cam.rotate(Vector3(0,1,0), portal_counterpart.rotation.y)
	
	#cam.rotation = Vector3(
	#	0,
	#	atan(cam_rot.z/cam_rot.x) if (cam_rot.x >=0) else (atan(cam_rot.z/cam_rot.x)+ PI),
	#	atan(cam_rot.y/cam_rot.z) if (cam_rot.z >=0) else (atan(cam_rot.y/cam_rot.z)+ PI)
	#)
	
func player_update():
	player_local_pos = player.position - global_position
	player_local_pos *= portal_counterpart.scale.y / scale.y
	
	var current_rot = rot_axis(Vector3(0,0,1.0), rotation)
	#print(current_rot)
	side = current_rot.dot(player_local_pos)
	#print(side)
	side = sign(side)
	#print(side)
	if side == 0:
		print("aaaaa")
	var current_touch = 0
	if colisions1.overlaps_body(player):
		current_touch += 1
		
	
	if (last_side!=side && current_touch==1 && last_touch == 1 && (player_local_pos - player_last_pos).length() < 1):
		#player_local_pos = portal_counterpart.position + (player.position - global_position)
		player.position = portal_counterpart.global_position + (rot_axis(rot_axis_inv(player.position - global_position, rotation), portal_counterpart.rotation)* (portal_counterpart.scale.y / scale.y))
		player.velocity = rot_axis(rot_axis_inv(player.velocity, rotation), portal_counterpart.rotation)
		player.velocity *= portal_counterpart.scale.y / scale.y
		
		player.up_direction = rot_axis(rot_axis_inv(player.up_direction, rotation), portal_counterpart.rotation)
		if change_gravity:
			player.gravity = rot_axis(rot_axis_inv(player.gravity, rotation), portal_counterpart.rotation)
		#print(player.gravity)
		
		var player_local_rot = rot_axis(Vector3(0,0,1), player.rotation)
		player_local_rot = rot_axis_inv(player_local_rot, rotation)
		player_local_rot = rot_axis(player_local_rot, portal_counterpart.rotation)
		#player_local_rot = rot_axis(player_local_rot, Vector3(player.get_viewport().get_camera_3d().rotation.x,0,0))
		
		
		player.rotation = rot_e(player_local_rot, player.up_direction)
		#player.rotation = rot_axis(rot_axis_inv(player.velocity, rotation), portal_counterpart.rotation)
		#player_local_pos = Vector3(0,100.0,0)
		#print(player_local_pos)
		#player.rotation.y += portal_counterpart.rotation.y - rotation.y
		player.scale *= portal_counterpart.scale.y / scale.y
		#player.get_child(0).scale.y = 7
		#player.rotation.x = 1
		#player.up_direction = Vector3(0,-1,0)
		
		
		#PhysicsServer3D.area_set_param(get_viewport().find_world_3d().space, PhysicsServer3D.AREA_PARAM_GRAVITY_VECTOR, Vector3(-1.0,-1.0,0.0))
		#portal_counterpart.camera_update()
		
	last_touch = current_touch
	last_side = side
	#print(player_local_pos)
	player_last_pos = player_local_pos
	
	
	
	portal_counterpart.camera_update()
	
	pass
	
func rot_axis(input: Vector3, rotation: Vector3):
	return(
		input
		.rotated( Vector3(0,0,1), rotation.z)
		.rotated( Vector3(1,0,0), rotation.x)
		.rotated( Vector3(0,1,0), rotation.y)
	)
	
func rot_axis_inv(input: Vector3, rotation: Vector3):
	return(
		input
		.rotated( Vector3(0,1,0), -rotation.y)
		.rotated( Vector3(1,0,0), -rotation.x)
		.rotated( Vector3(0,0,1), -rotation.z)
	)
	
func rot_e(direction_vector: Vector3, up: Vector3):
	var new_rot = Vector3(0,0,0)
		
	new_rot.y = atan2(direction_vector.x, direction_vector.z)
	direction_vector = rot_axis(direction_vector, Vector3(0,-new_rot.y,0))
	
	new_rot.x = atan2(-direction_vector.y, direction_vector.z)
	direction_vector = rot_axis(direction_vector, Vector3(-new_rot.x,0,0))
	
	var local_up = rot_axis_inv(up, new_rot)
	new_rot.z = atan2(-local_up.x, local_up.y)
	direction_vector = rot_axis(direction_vector, Vector3(0,0,-new_rot.z))
	
	return(new_rot)
