extends Node3D


@export var camera : Camera3D
@export var seat_mesh : MeshInstance3D
@export var button_mesh : MeshInstance3D
@export var canvas : CanvasLayer
@export var person_scene : PackedScene

var people_right : Array[Node3D]
var people_left : Array[Node3D]

@export var left_points : Array[Node3D]
@export var right_points : Array[Node3D]  # the point at index 0 is inside the heaven or hell gate

var _player : CharacterBody3D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	camera.current = false
	people_left.resize(9)
	people_right.resize(9)
	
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
		

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func swap_cameras(into_seat : bool, player : CharacterBody3D):
	if into_seat:
		player.process_mode = Node.PROCESS_MODE_DISABLED
		player.visible = false
		
		canvas.visible = true
		camera.current = true
		Input.mouse_mode = Input.MOUSE_MODE_CONFINED
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		_player = player
		
	else:
		player.process_mode = Node.PROCESS_MODE_ALWAYS
		player.visible = true
		
		canvas.visible = false
		camera.current = false
		
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
		


func _on_button_pressed() -> void:
	print("button pressed")
	button_mesh.scale = Vector3(.8,.8,.8)
	await get_tree().create_timer(0.3).timeout
	button_mesh.scale = Vector3(1,1,1)
	swap_cameras(false, _player)
	
	
func move_to_position(destination: Vector3, target_node : Node3D, time : float) -> void:
	# Create a new Tween
	var tween = create_tween()
	
	# Animate the "position" property to the destination over 1.0 second
	tween.tween_property(target_node, "position", destination, time)
