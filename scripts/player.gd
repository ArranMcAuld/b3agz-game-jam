extends CharacterBody3D

@export var camera : Node3D
@export var double_jump_particles : GPUParticles3D
@export var raycast : RayCast3D

@export var Player_rig : Node3D

@export var animation_tree : AnimationTree
@onready var state_machine: AnimationNodeStateMachinePlayback = animation_tree.get("parameters/playback")

var player_has_key = false

var player_has_had_key_before : bool = false

var previously_ungrounded = false


var knockback: Vector3 = Vector3.ZERO

var jumps : int = 2

var found_seat : bool = false

var seat : Node3D = null

const SPEED = 6.0
const ACCELERATION = 60.0   
const FRICTION = 70.0        
const AIR_FRICTION = 15.0     
const MAX_SPEED = 6.0
const JUMP_VELOCITY = 8.0
const DOUBLE_JUMP_VELOCITY = 9.0
const mouse_sensitivity : float = 0.002
const DOUBLE_JUMP_SPEED_BOOST : float = 1.0

var MAX_JUMPS : int = 2

var Paused : bool = false

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	
	seat = null
	Paused = false
	
	var player_rig_script = Player_rig.get_script() 
	player_rig_script.Load_character_atlas("res://art_assets/Character_rig/Character_atlases/Player character rig atlas.png")

func _unhandled_input(event: InputEvent) -> void:
	# Handle mouse look
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		# Rotate the whole player body left/right
		rotate_y(-event.relative.x * mouse_sensitivity)
		# Rotate only the camera up/down 
		camera.rotate_x(-event.relative.y * mouse_sensitivity)
		# Prevent the camera from flipping upside down
		camera.rotation.x = clamp(camera.rotation.x, deg_to_rad(-50), deg_to_rad(50))
	
	
	if event.is_action_pressed("ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func _physics_process(delta: float) -> void:
	
	
	
	if previously_ungrounded:
		if is_on_floor():
			%PoofSFX.play()
			double_jump_particles.restart()
		
	if not is_on_floor():
		previously_ungrounded = true
	if is_on_floor():
		previously_ungrounded = false
	
	
	if player_has_key:
		%KeyAttachment.visible = true
		if !player_has_had_key_before: 
			player_has_had_key_before = true
			get_tree().current_scene.tutorial_step(3)
	else:
		%KeyAttachment.visible = false
	
	var input_dir := Input.get_vector("a", "d", "w", "s")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	
	if not is_on_floor():
		velocity += get_gravity() * delta
		if jumps == MAX_JUMPS:
			jumps = MAX_JUMPS - 1
		%WalkSFX.volume_db = -50
	else:
		jumps = MAX_JUMPS
		if input_dir:
			
			%WalkSFX.volume_db = 5
		else:
			%WalkSFX.volume_db = -50
	
		
		
	if input_dir:
		#if animation_player.current_animation == "Idle_action":
		state_machine.travel("Walk")
	else:
		state_machine.travel("Idle_action")

	
	if Input.is_action_just_pressed("ui_accept") and jumps > 0:
		if is_on_floor():
			velocity.y += JUMP_VELOCITY
			state_machine.travel("Jump")
			%JumpSFX.play()
		else:
			double_jump_particles.restart()
			velocity.y += DOUBLE_JUMP_VELOCITY - velocity.y/1.5
			state_machine.travel("Double Jump")
			%DoubleJumpSFX.play()
			if direction:
				velocity.x += direction.x * DOUBLE_JUMP_SPEED_BOOST
				velocity.z += direction.z * DOUBLE_JUMP_SPEED_BOOST
		jumps -= 1

	
	var current_horizontal := Vector2(velocity.x, velocity.z)
	var target_horizontal := Vector2(direction.x, direction.z) * SPEED

	if direction:
		
		var rate := ACCELERATION
		if current_horizontal.length() > SPEED and current_horizontal.dot(target_horizontal) > 0:
			rate = FRICTION if is_on_floor() else AIR_FRICTION
		current_horizontal = current_horizontal.move_toward(target_horizontal, rate * delta)
	else:
		var friction := FRICTION if is_on_floor() else AIR_FRICTION
		current_horizontal = current_horizontal.move_toward(Vector2.ZERO, friction * delta)

	velocity.x = current_horizontal.x
	velocity.z = current_horizontal.y
	
	#spawn player after falling off
	if global_position.y < -5.0:
		global_position = Vector3(-3,2,0)

	move_and_slide()
	
	
	if raycast.is_colliding():
			var collider := raycast.get_collider()
			if collider and collider.is_in_group("seat"):
				seat = collider.get_parent()
				found_seat = true
				
				var overlay_mat = seat.seat_mesh.material_overlay as ShaderMaterial
				if overlay_mat:
					overlay_mat.set_shader_parameter("outline_color", Color.WHITE)
			else:
				if found_seat:
					var overlay_mat = seat.seat_mesh.material_overlay as ShaderMaterial
					if overlay_mat:
						overlay_mat.set_shader_parameter("outline_color", Color.BLACK)
	if Input.is_action_just_pressed("e"):
		if Input.mouse_mode != Input.MOUSE_MODE_CAPTURED:
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
			return
		
		if raycast.is_colliding():
			var collider := raycast.get_collider()
			if collider and collider.is_in_group("seat"):
				seat = collider.get_parent()
				found_seat = true
				
				var overlay_mat = seat.seat_mesh.material_overlay as ShaderMaterial
				if overlay_mat:
					overlay_mat.set_shader_parameter("outline_color", Color.WHITE)
					
				
				var seat2 = collider.get_parent()
				print(seat2.name)
				seat2.swap_cameras(true, self)
				Paused = true
			else:
				if found_seat:
					var overlay_mat = seat.seat_mesh.material_overlay as ShaderMaterial
					if overlay_mat:
						overlay_mat.set_shader_parameter("outline_color", Color.BLACK)
				
					
			
				
				
func get_key():
	player_has_key = true

func remove_key():
	player_has_key = false
