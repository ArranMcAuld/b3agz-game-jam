extends Node2D


func _ready() -> void:
	
	%AudioStreamPlayer.play()
	Globals.in_tutorial = false
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	Input.mouse_mode = Input.MOUSE_MODE_CONFINED
	%DeathMessageLabel.text = Globals.lose_reason
	
	
	%LoseText.modulate = Color.BLACK
	%DeathMessageLabel.modulate = Color.BLACK
	%Restart.modulate = Color.BLACK
	
	var tween := create_tween()
	tween.tween_property(%DeathMessageLabel, "modulate", Color.WHITE, 5.0)
	
	var tween2 := create_tween()
	tween2.tween_property(%LoseText, "modulate", Color.WHITE, 3.0)
	
	var tween3 := create_tween()
	tween3.tween_property(%Restart, "modulate", Color.WHITE, 6.0)

func _on_restart_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/levels/world.tscn")
