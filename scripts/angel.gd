extends Node3D


@export var angel_speed : float = 8.0
@export var push_force: float = 40.0

@export var animation_tree : AnimationTree

@export var Character_rig : Node3D

@onready var state_machine: AnimationNodeStateMachinePlayback = animation_tree.get("parameters/playback")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	%PathFollow3D.progress += angel_speed * delta

func _ready() -> void:
	var Character_rig_script = Character_rig.get_script()
	
	Character_rig_script.Load_character_atlas("res://art_assets/Character_rig/Character_atlases/Angel character rig atlas.png")
	Character_rig_script.Set_emotion(Character_rig_script.Character_rig_emotions.Angry)
	
	#state_machine.travel("Fly anim angels")

func _on_area_3d_body_entered(body: Node3D) -> void:
	if body.is_in_group("player") and body is CharacterBody3D:
		
		var push_dir: Vector3 = body.global_position - %Area3D.global_position
		push_dir.y = 0
		push_dir = push_dir.normalized()
		
		
		body.velocity += push_dir * push_force
		
