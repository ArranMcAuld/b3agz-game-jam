extends Node3D
@export var start_button : Button
@export var quit_button : Button
@export var credits_button : Button

@export var Credits : Control

func _ready() -> void:
	start_button.pressed.connect(start_button_pressed)
	quit_button.pressed.connect(quit_button_pressed)
	credits_button.pressed.connect(credits_button_pressed)
	
	Credits.visible = false

func start_button_pressed():
	get_tree().change_scene_to_file("res://scenes/levels/loading_scene.tscn")

func quit_button_pressed():
	get_tree().quit()

func credits_button_pressed():
	Credits.visible = !Credits.visible
