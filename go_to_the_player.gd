extends Camera3D
@export var player: CharacterBody3D
@export var portal: MeshInstance3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var player_local_pos = player.position - portal.position
	position = (
		player_local_pos
		#.rotated( Vector3(0,1,0), portal.rotation.y)
		#.rotated( Vector3(1,0,0), portal.rotation.x)
		.rotated( Vector3(0,0,1), portal.rotation.z)
		.rotated( Vector3(1,0,0), portal.rotation.x)
		.rotated( Vector3(0,1,0), portal.rotation.y)
	)
	rotation = player.get_viewport().get_camera_3d().rotation + player.rotation + portal.rotation
