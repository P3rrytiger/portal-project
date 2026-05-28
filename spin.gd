extends Node3D
var portals: Array[Node3D]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for child in get_children():
		if child is Node3D:
			portals.push_front(child)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	for portal in portals:
		portal.rotation.z += delta
		pass
	
	pass
