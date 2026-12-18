extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	%Label.modulate = Color.BLACK
	
	var tween := create_tween()
	tween.tween_property(%Label, "modulate", Color.WHITE, 2.0)
	
	await get_tree().create_timer(5.0).timeout
	get_tree().change_scene_to_file("res://scenes/levels/world.tscn")
	
	
	
