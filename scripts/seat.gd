extends Node3D


@export var camera : Camera3D
@export var seat_mesh : MeshInstance3D
@export var button_mesh : MeshInstance3D
@export var button_base_mesh : MeshInstance3D
@export var canvas : CanvasLayer
@export var person_scene : PackedScene
@export var lever_base_mesh : MeshInstance3D
@export var lever_base2_mesh : MeshInstance3D
@export var lever_mesh : MeshInstance3D
@export var lever_ball_mesh : MeshInstance3D

var fade_tween: Tween
var people_right : Array[Node3D]
var people_left : Array[Node3D]
var lever_back : bool = true
var can_use_lever : bool = true
var can_press_button : bool = true

var has_entered_seat_before = false

var correct_people : int # the number of people that had a higher score but were still sent to hell/lower score and sent to heaven, number of times the right decision was made
var incorrect_people : int

var two_people_to_be_destroyed : Array[Node3D]

var timer: Timer

@export var left_points : Array[Node3D]
@export var right_points : Array[Node3D]  # the point at index 0 is inside the heaven or hell gate
@export var heaven_enter_point : Node3D
@export var hell_enter_point : Node3D

var _player : CharacterBody3D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	camera.current = false
	people_left.resize(9)
	people_right.resize(9)
	two_people_to_be_destroyed.resize(2)
	%SortingMusicPlayer.volume_db = -500
	for i in range(people_left.size()):
		if i == 0:
			#left
			people_left[i] = person_scene.instantiate()
			left_points[i].add_child(people_left[i])
			people_left[i].global_position = left_points[i].global_position
			people_left[i].put_on_left(true)
			people_left[i].show_label(true)
			
			#right
			people_right[i] = person_scene.instantiate()
			right_points[i].add_child(people_right[i])
			people_right[i].global_position = right_points[i].global_position
			people_right[i].put_on_left(false)
			people_right[i].show_label(true)
		else:
			#left
			people_left[i] = person_scene.instantiate()
			add_child(people_left[i])
			people_left[i].global_position = left_points[i].global_position
			people_left[i].put_on_left(true)
			people_left[i].show_label(false)
			
			#right
			people_right[i] = person_scene.instantiate()
			add_child(people_right[i])
			people_right[i].global_position = right_points[i].global_position
			people_right[i].put_on_left(false) 
			people_right[i].show_label(false)
		
	people_left[0].label.visible = false
	people_right[0].label.visible = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_accept") and _player != null and !get_tree().current_scene.currently_on_tutorial:
		swap_cameras(false, _player)
	if timer:
		var time_remaining: int = ceil(timer.time_left)
		%Timer.text = str(time_remaining)
	
		
	

func swap_cameras(into_seat : bool, player : CharacterBody3D):
	
	
		
	if into_seat:
		
		
		
		
		if player.player_has_key:
			if !has_entered_seat_before:
				get_tree().current_scene.tutorial_step(4)
			people_left[0].label.visible = true
			people_right[0].label.visible = true
			key_in_sequence()
			%KeyUsedSound.play()
			player.remove_key()
			var overlay_mat = seat_mesh.material_overlay as ShaderMaterial
			if overlay_mat:
				overlay_mat.set_shader_parameter("outline_color", Color.BLACK)
			player.process_mode = Node.PROCESS_MODE_DISABLED
			player.visible = false
			
			canvas.visible = true
			camera.current = true
			Input.mouse_mode = Input.MOUSE_MODE_CONFINED
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
			_player = player
			
			
			switch_to_sorting(2.0)
		else:
			%KeyDeclinedSound.play()	
			
	else:
		
		if !has_entered_seat_before:
				has_entered_seat_before = true
				get_tree().current_scene.tutorial_step(7)
		people_left[0].label.visible = false
		people_right[0].label.visible = false
		player.process_mode = Node.PROCESS_MODE_ALWAYS
		player.visible = true
			
		canvas.visible = false
		camera.current = false
			
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
		switch_to_platforming(2)


func switch_to_sorting(duration := 1.0) -> void:
	if fade_tween:
		fade_tween.kill() #

	if not %SortingMusicPlayer.playing:
		%SortingMusicPlayer.volume_db = -80.0
		%SortingMusicPlayer.play()

	fade_tween = create_tween().set_parallel(true)
	fade_tween.tween_property(%PlatformingMusicPlayer, "volume_db", -80.0, duration)
	fade_tween.tween_property(%SortingMusicPlayer, "volume_db", -20.0, duration)


func switch_to_platforming(duration := 1.0) -> void:
	if fade_tween:
		fade_tween.kill() #

	if not %PlatformingMusicPlayer.playing:
		%PlatformingMusicPlayer.volume_db = -80.0
		%PlatformingMusicPlayer.play()

	fade_tween = create_tween().set_parallel(true)
	fade_tween.tween_property(%SortingMusicPlayer, "volume_db", -80.0, duration)
	fade_tween.tween_property(%PlatformingMusicPlayer, "volume_db", -20.0, duration)

func _on_button_pressed() -> void:
	if can_press_button:
		#left is heaven right is hell
		if people_left[0].score > people_right[0].score:
			incorrect_people += 1
			%IncorrectSFX.play()
		else:
			%CorrectSFX.play()
			correct_people += 1
		print("correct people:")
		print(correct_people)
			
		print("button pressed")
		can_press_button = false
		can_use_lever = false
		%ButtonSound.play()
		var prev_button_pos = button_mesh.position
		button_mesh.position = prev_button_pos-Vector3(0,0.25,0)
		move_up_queue(1.0)
		await get_tree().create_timer(1.0).timeout
		button_mesh.position = prev_button_pos
		#swap_cameras(false, _player)
		
		can_press_button = true
		can_use_lever = true
	
	
func move_up_queue(time : float):
	can_use_lever = false
	for i in range(people_left.size()):
		if i == 0:
			move_to_position(heaven_enter_point.global_position,people_left[i],time)
			move_to_position(hell_enter_point.global_position,people_right[i],time)
			people_right[i].show_label(false)
			people_left[i].show_label(false)
			
			two_people_to_be_destroyed[0] = people_left[0]
			two_people_to_be_destroyed[1] = people_right[0]
			destroy_front_of_queue(time)
		else:
			move_to_position(left_points[i-1].global_position,people_left[i],time)
			move_to_position(right_points[i-1].global_position,people_right[i],time)
			
		if i == 1:
			people_left[i].reparent(left_points[0])
			people_right[i].reparent(right_points[0])
			people_left[i].show_label(true)
			people_right[i].show_label(true)
			
	for i in range(people_left.size() - 1):
		people_left[i] = people_left[i + 1]
		people_right[i] = people_right[i + 1]
	if not people_left.is_empty():
		people_left[-1] = person_scene.instantiate()
		left_points[-1].add_child(people_left[-1])
		people_left[-1].global_position = left_points[-1].global_position
		people_left[-1].put_on_left(true)
		people_left[-1].show_label(false)
		
		people_right[-1] = person_scene.instantiate()
		right_points[-1].add_child(people_right[-1])
		people_right[-1].global_position = right_points[-1].global_position
		people_right[-1].put_on_left(false)
		people_right[-1].show_label(false)
	
	await get_tree().create_timer(1.1).timeout
	can_use_lever = true
		
func destroy_front_of_queue(time : float):
	await get_tree().create_timer(time).timeout
	two_people_to_be_destroyed[0].queue_free()
	two_people_to_be_destroyed[1].queue_free()
		
func move_to_position(destination: Vector3, target_node : Node3D, time : float) -> void:
	var tween = create_tween()
	tween.tween_property(target_node, "global_position", destination, time)

	


func _on_button_mouse_entered() -> void:
	var overlay_mat = button_mesh.material_overlay as ShaderMaterial
	var overlay_base_mat = button_base_mesh.material_overlay as ShaderMaterial
	if overlay_mat:
		overlay_mat.set_shader_parameter("outline_color", Color.WHITE)
		overlay_base_mat.set_shader_parameter("outline_color", Color.WHITE)


func _on_button_mouse_exited() -> void:
	var overlay_mat = button_mesh.material_overlay as ShaderMaterial
	var overlay_base_mat = button_base_mesh.material_overlay as ShaderMaterial
	if overlay_mat:
		overlay_mat.set_shader_parameter("outline_color", Color.BLACK)
		overlay_base_mat.set_shader_parameter("outline_color", Color.BLACK)

func _set_level_outline_color(color : Color) -> void:
	var overlay_mat = lever_base_mesh.material_overlay as ShaderMaterial
	var overlay_mat2 = lever_base2_mesh.material_overlay as ShaderMaterial
	var lever_mat = lever_mesh.material_overlay as ShaderMaterial
	var lever_ball_mat = lever_ball_mesh.material_overlay as ShaderMaterial
	
	if overlay_mat:
		overlay_mat.set_shader_parameter("outline_color", color)
	
	if overlay_mat2:
		overlay_mat2.set_shader_parameter("outline_color", color)
	
	if lever_mat:
		lever_mat.set_shader_parameter("outline_color", color)
	
	if lever_ball_mat:
		lever_ball_mat.set_shader_parameter("outline_color", color)	

func _on_lever_mouse_entered() -> void:
	_set_level_outline_color(Color.WHITE)


func _on_lever_mouse_exited() -> void:
	_set_level_outline_color(Color.BLACK)


func _on_lever_pressed() -> void:
	if can_use_lever:
		%LeverSound.play()
		can_use_lever = false
		can_press_button = false
		
		var temp = people_left[0]
		people_left[0] = people_right[0]
		people_right[0] = temp
		
		var temp_point = left_points[0]
		left_points[0] = right_points[0]
		right_points[0] = temp_point
		
		people_right[0].put_on_left(false)
		people_left[0].put_on_left(true)
		
		
		if lever_back:
			var tween = create_tween()
			tween.tween_property(lever_mesh, "rotation_degrees", Vector3(-60, 0, -90), 1.0)
			lever_back = false
			
			var tween2 = create_tween()
			tween2.tween_property(%Spinner, "rotation_degrees", Vector3(0, 180, 0), 1.0)
		else:  
			var tween = create_tween()
			tween.tween_property(lever_mesh, "rotation_degrees", Vector3(45, 0, -90), 1.0)
			lever_back = true
			
			var tween2 = create_tween()
			tween2.tween_property(%Spinner, "rotation_degrees", Vector3(0, 0, 0), 1.0)
		await get_tree().create_timer(1.1).timeout
		can_use_lever = true
		can_press_button = true
		
		
func key_in_sequence():
	%"The Key".visible = true
	can_use_lever = false
	can_press_button = false
	move_to_position(%KeyPos.global_position, %"The Key", 0.5)
	await get_tree().create_timer(0.5).timeout
	var tween := create_tween()
	tween.tween_property(%"The Key", "global_rotation_degrees", Vector3(0, 90.0, 270.0), 0.5)
	await get_tree().create_timer(0.5).timeout
	can_use_lever = true
	can_press_button = true
	
	#start timer 2 minute
	timer = Timer.new()
	timer.process_mode = Node.PROCESS_MODE_PAUSABLE
	timer.wait_time = 120.0
	timer.one_shot = true
	timer.autostart = true
	
	timer.timeout.connect(_on_timer_timeout)
	
	add_child(timer)
	var tween2 = create_tween()
	tween2.tween_property(%Dial, "global_rotation_degrees", Vector3(90, 0, 0), 60.0)
	await get_tree().create_timer(61.0).timeout
	%Dial.global_rotation = Vector3(-90, 0, 0)
	
	
func _on_timer_timeout() -> void:
	%TimerUpSFX.play()
	await get_tree().create_timer(.5).timeout
	swap_cameras(false, _player)
	
	
func key_out_sequence():
	move_to_position(%KeyPos.global_position, %"The Key", 0.5)
	
