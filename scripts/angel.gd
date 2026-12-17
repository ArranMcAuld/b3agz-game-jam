extends Node3D


@export var angel_speed : float = 8.0
@export var push_force: float = 40.0


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	%PathFollow3D.progress += angel_speed * delta


func _on_area_3d_body_entered(body: Node3D) -> void:
	if body.is_in_group("player") and body is CharacterBody3D:
		
		var push_dir: Vector3 = body.global_position - %Area3D.global_position
		push_dir.y = 0
		push_dir = push_dir.normalized()
		
		
		body.velocity += push_dir * push_force
		
