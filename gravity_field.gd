extends Node3D
var player: CharacterBody3D
var area: Area3D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	player = get_tree().get_first_node_in_group("Player")
	area = $Area3D
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if(area.overlaps_body(player)):
		player.gravity = rot_axis(9.8  * Vector3.DOWN, rotation)
	pass
	
func rot_e(direction_vector: Vector3, up: Vector3) ->Vector3:
	var new_rot = Vector3(0,0,0)
		
	new_rot.y = atan2(direction_vector.x, direction_vector.z)
	direction_vector = rot_axis(direction_vector, Vector3(0,-new_rot.y,0))
	
	new_rot.x = atan2(-direction_vector.y, direction_vector.z)
	direction_vector = rot_axis(direction_vector, Vector3(-new_rot.x,0,0))
	
	var local_up = rot_axis_inv(up, new_rot)
	new_rot.z = atan2(-local_up.x, local_up.y)
	direction_vector = rot_axis(direction_vector, Vector3(0,0,-new_rot.z))
	
	return(new_rot)
	
func rot_axis(input: Vector3, rotation: Vector3) ->Vector3:
	return(
		input
		.rotated( Vector3(0,0,1), rotation.z)
		.rotated( Vector3(1,0,0), rotation.x)
		.rotated( Vector3(0,1,0), rotation.y)
	)
	
func rot_axis_inv(input: Vector3, rotation: Vector3) ->Vector3:
	return(
		input
		.rotated( Vector3(0,1,0), -rotation.y)
		.rotated( Vector3(1,0,0), -rotation.x)
		.rotated( Vector3(0,0,1), -rotation.z)
	)
	
