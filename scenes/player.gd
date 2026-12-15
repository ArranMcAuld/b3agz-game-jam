extends CharacterBody3D

@export var camera : Node3D


var jumps : int = 2

const SPEED = 0.4
const MAX_SPEED = 6.0
const JUMP_VELOCITY = 8.0
const DOUBLE_JUMP_VELOCITY = 9.0
const mouse_sensitivity : float = 0.002

const MAX_JUMPS : int = 2



func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	
func _unhandled_input(event: InputEvent) -> void:
	# Handle mouse look
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		# Rotate the whole player body left/right (Y-axis)
		rotate_y(-event.relative.x * mouse_sensitivity)
		# Rotate only the camera up/down (X-axis)
		camera.rotate_x(-event.relative.y * mouse_sensitivity)
		# Prevent the camera from flipping upside down
		camera.rotation.x = clamp(camera.rotation.x, deg_to_rad(-89), deg_to_rad(89))
	
	# Allow freeing the mouse cursor with Escape
	if event.is_action_pressed("ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	else:
		jumps = MAX_JUMPS

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and jumps > 0:
		if is_on_floor():
			velocity.y += JUMP_VELOCITY
		else:
			velocity.y += DOUBLE_JUMP_VELOCITY - velocity.y/1.5
		jumps -= 1

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("a", "d", "w", "s")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x += (direction.x * SPEED)
		velocity.z += (direction.z * SPEED)
		if velocity.x > MAX_SPEED:
			velocity.x = MAX_SPEED
		elif -velocity.x > MAX_SPEED:
			velocity.x = -MAX_SPEED
		if velocity.z > MAX_SPEED:
			velocity.z = MAX_SPEED
		elif -velocity.z > MAX_SPEED:
			velocity.z = -MAX_SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()
