extends CharacterBody3D

@export var camera : Node3D
@export var double_jump_particles : GPUParticles3D
@export var raycast : RayCast3D


var jumps : int = 2

var found_seat : bool = false

var seat : Node3D = null

const SPEED = 6.0
const MAX_SPEED = 6.0
const JUMP_VELOCITY = 8.0
const DOUBLE_JUMP_VELOCITY = 9.0
const mouse_sensitivity : float = 0.002
const DOUBLE_JUMP_SPEED_BOOST : float = 1.0

const MAX_JUMPS : int = 2

var Paused : bool = false

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	
	seat = null
	Paused = false

func _unhandled_input(event: InputEvent) -> void:
	# Handle mouse look
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		# Rotate the whole player body left/right
		rotate_y(-event.relative.x * mouse_sensitivity)
		# Rotate only the camera up/down 
		camera.rotate_x(-event.relative.y * mouse_sensitivity)
		# Prevent the camera from flipping upside down
		camera.rotation.x = clamp(camera.rotation.x, deg_to_rad(-70), deg_to_rad(70))
	
	
	if event.is_action_pressed("ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func _physics_process(delta: float) -> void:
	
	var input_dir := Input.get_vector("a", "d", "w", "s")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	
	if not is_on_floor():
		velocity += get_gravity() * delta
		if jumps == MAX_JUMPS:
			jumps = MAX_JUMPS - 1
	else:
		jumps = MAX_JUMPS

	
	if Input.is_action_just_pressed("ui_accept") and jumps > 0:
		if is_on_floor():
			velocity.y += JUMP_VELOCITY
		else:
			double_jump_particles.restart()
			velocity.y += DOUBLE_JUMP_VELOCITY - velocity.y/1.5
			if direction:
				velocity.x += direction.x * DOUBLE_JUMP_SPEED_BOOST
				velocity.z += direction.z * DOUBLE_JUMP_SPEED_BOOST
		jumps -= 1


	
	if direction:
		velocity.x = (direction.x * SPEED)
		velocity.z = (direction.z * SPEED)
		#if velocity.x > MAX_SPEED:
			#velocity.x = MAX_SPEED
		#elif -velocity.x > MAX_SPEED:
			#velocity.x = -MAX_SPEED
		#if velocity.z > MAX_SPEED:
			#velocity.z = MAX_SPEED
		#elif -velocity.z > MAX_SPEED:
			#velocity.z = -MAX_SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()
	
	if Input.is_action_just_pressed("e"):
		if Input.mouse_mode != Input.MOUSE_MODE_CAPTURED:
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
			return
		
		if raycast.is_colliding():
			var collider := raycast.get_collider()
			if collider and collider.is_in_group("seat"):
				seat = collider.get_parent()
				found_seat = true
				var overlay_mat = seat.SeatMesh1.material_overlay as ShaderMaterial
				if overlay_mat:
					overlay_mat.set_shader_parameter("outline_color", Color.WHITE)
				var overlay_mat2 = seat.SeatMesh2.material_overlay as ShaderMaterial
				if overlay_mat2:
					overlay_mat.set_shader_parameter("outline_color", Color.WHITE)
					
				
				var seat2 = collider.get_parent()
				print(seat2.name)
				seat2.swap_cameras(true, self)
				Paused = true
			else:
				if found_seat:
					var overlay_mat = seat.SeatMesh1.material_overlay as ShaderMaterial
					if overlay_mat:
						overlay_mat.set_shader_parameter("outline_color", Color.BLACK)
					var overlay_mat2 = seat.SeatMesh2.material_overlay as ShaderMaterial
					if overlay_mat2:
						overlay_mat.set_shader_parameter("outline_color", Color.BLACK)
				
					
			if collider and collider.is_in_group("card"):
				pass
				
