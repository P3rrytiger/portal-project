extends Node3D
@export var thing: bool
var timer : float


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	timer = 0
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	timer += delta * 2
	if thing:
		#$portal2.rotation.x += 1*delta
		$portal2.position.z += sin(timer) * delta *2
	else:
		#$portal.rotation.y -= 1*delta
		$portal.position.z += sin(timer) * delta *2
	pass
