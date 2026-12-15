extends Node3D


@export var camera : Camera3D
@export var seat_mesh : MeshInstance3D
@export var button_mesh : MeshInstance3D
@export var canvas : CanvasLayer

var _player : CharacterBody3D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	camera.current = false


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
