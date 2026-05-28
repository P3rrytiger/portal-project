extends CharacterBody3D


const SPEED = 5.0
const JUMP_VELOCITY = 4.5
var mouse: InputEventMouseMotion
var mouse_pos: Vector2
var gravity : Vector3

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	Input.use_accumulated_input = true
	gravity = PhysicsServer3D.area_get_param(get_viewport().find_world_3d().space, PhysicsServer3D.AREA_PARAM_GRAVITY_VECTOR) * 9.8 
func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		mouse = event
		#print(mouse.screen_relative.x)
		#if mouse.screen_relative.length() <= 1 || (mouse_pos.x == mouse.screen_relative.x && mouse_pos.y == mouse.screen_relative.y):
		#	mouse.screen_relative = Vector2(0,0)
		#mouse_pos = mouse.screen_relative
		

func _process(delta: float) -> void:
	
	
	
	if mouse is not InputEventMouseMotion:
		return
		
	if mouse.screen_relative.length() <= 1 || (mouse_pos.x == mouse.screen_relative.x && mouse_pos.y == mouse.screen_relative.y):
		mouse.screen_relative = Vector2(0,0)
		
	mouse_pos = mouse.screen_relative
	$Camera3D.rotation.x -= mouse.screen_relative.y*delta
	#rotation.y -= mouse.screen_relative.x*delta
	
	rotation = rot_e(rot_axis(Vector3(0,0,1), rotation).rotated(up_direction, -mouse.screen_relative.x*delta), up_direction)
	
	#print(mouse.screen_relative.x)
	#print(mouse.screen_relative.y)
	#print("hi")
	
	
	if abs($Camera3D.rotation.x)>PI/2:
		$Camera3D.rotation.x = ($Camera3D.rotation.x / abs($Camera3D.rotation.x)) * (PI/2 - 0.001)
	

func _physics_process(delta: float) -> void:
	# Add the gravity.
	
	
	
	if not is_on_floor():
		velocity += gravity*scale*delta
		
	var new_up_direction = up_direction
	if -gravity.normalized() != up_direction:
		new_up_direction = (up_direction.move_toward(-gravity.normalized(), 0.2) + Vector3(0.001,0.001,0.001)).normalized()
	
	#print(new_up_direction)
	#print(rotation)
	var player_forward = rot_axis(rot_axis(-Vector3.FORWARD, $Camera3D.rotation), rotation)
	var new_rot = rot_e(player_forward, new_up_direction)
	print("base")
	var temp = rot_axis_inv(-gravity, new_rot).normalized()
	print(temp)
	if temp.y < 0 && temp.y > -0.5 && abs(temp.x) < 0.5 && abs(temp.x) < 0.5:
		print("lollolo")
		#player_forward = player_forward.move_toward(-gravity.normalized(), 1).normalized()
		temp = rot_axis(temp, Vector3(0.1,0,0))
		player_forward = player_forward.move_toward(rot_axis(temp, new_rot), 0.3)
		#player_forward = -gravity.normalized()
		new_rot = rot_e(player_forward, new_up_direction)
	var relitive_up = rot_axis_inv(new_up_direction, new_rot)
	$Camera3D.rotation.x = atan2(-relitive_up.z, relitive_up.y)
	var new_rot_ang = rot_e(rot_axis(rot_axis(-Vector3.FORWARD, -$Camera3D.rotation), new_rot), new_up_direction)
	
	
	rotation = new_rot_ang
	
	#var temp = move_toward(rotation.x, 0, 0.1)
	#$Camera3D.rotation.x = rotation.x - temp
	#rotation.x = temp
	
	#rotation = rot_e(
		#rot_axis(
			#rot_axis_inv(
				#rot_axis(Vector3(0,0,1), rotation),
				#rot_e(up_direction, Vector3(1,1,1).normalized())
			#),
			#rot_e(new_up_direction, Vector3(1,1,1).normalized())
		#),
		#new_up_direction
	#)
	
	up_direction = new_up_direction

	velocity = rot_axis_inv(velocity, rotation)
	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		
		
		
		velocity.y = JUMP_VELOCITY  * scale.y

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("leftward", "rightward", "forward", "backward")
	
	var direction : Vector3
	direction = Vector3(input_dir.x, 0, input_dir.y).normalized()
	#print(direction)
	
	if direction:
		#velocity.x = direction.x * SPEED
		#velocity.z = direction.z * SPEED
		velocity.x = move_toward(velocity.x, direction.x * SPEED * scale.y, delta*SPEED*5.0)
		#velocity.y = move_toward(velocity.y, direction.y * SPEED * scale.y, delta*SPEED*5.0)
		velocity.z = move_toward(velocity.z, direction.z * SPEED * scale.y, delta*SPEED*5.0)
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED*delta*10.0)
		#velocity.y = move_toward(velocity.y, 0, SPEED*delta*10.0)
		velocity.z = move_toward(velocity.z, 0, SPEED*delta*10.0)
		pass
		
	velocity = rot_axis(velocity, rotation)
	

	move_and_slide()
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
	
