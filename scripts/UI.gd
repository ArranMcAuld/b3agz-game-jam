extends Node

var score : int = 0
var current_quota : int = 3
var quota_index : int = 0
var all_quotas : Array[int] = [3,7,13,20,28,37,50]
var time_per_quota : float = 300
var incorrect_score : int = 0

var current_tutorial_index : int = 0

var can_click_to_skip : bool = false
var currently_on_tutorial : bool = false

@export var tutorial_scenes : Array[CanvasLayer]

var timer : Timer
var accuracy : float
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	if Globals.first_run:
		Globals.tutorial_steps_completed.resize(tutorial_scenes.size())
		Globals.first_run = false
	
	%HSlider.min_value = 0
	timer = Timer.new()
	timer.process_mode = Node.PROCESS_MODE_PAUSABLE
	timer.wait_time = time_per_quota
	timer.one_shot = true
	timer.autostart = true
	timer.timeout.connect(_on_timer_timeout)
	
	add_child(timer)
	
	tutorial_step(0)
	
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	if quota_index == 6:
		get_tree().change_scene_to_file("res://scenes/levels/WinScreen.tscn")
	
	if Input.is_action_just_pressed("e"):
		if can_click_to_skip and currently_on_tutorial:
			exit_tutorial_scene()
			
	score = %Seat.correct_people
	incorrect_score = %Seat.incorrect_people
	%HSlider.max_value = current_quota
	%HSlider.value = score
	%Score.text = str(score)
	%Quoata.text = str(current_quota)
	var time_remaining: int = ceil(timer.time_left)
	%TimeTillNextQuota.text = str(time_remaining)
	if score > 0:
		accuracy = int((float(score)/(score + incorrect_score)) * 100.0)
		%AccuracyPercent.text = str(accuracy) + "%"
	if score == current_quota:
		#do the pop up
		if accuracy > 59:
			quota_index += 1
			current_quota = all_quotas[quota_index]
			restart_timer()
		else:
			
			
			lose("You were not accurate enough. You need to have an accuracy over 60% by the end of each quota.")
			
	

func restart_timer():
	timer.start()
	
	
	
	
func _on_timer_timeout() -> void:
	lose("You ran out of time. You have 5 minutes to complete each quota")
	
func lose(lose_message : String):
	Globals.lose_reason = lose_message
	get_tree().change_scene_to_file("res://scenes/LoseScreen.tscn")
	
	
func tutorial_step(index : int):
	if Globals.in_tutorial:
		if Globals.tutorial_steps_completed[index] == false:
			%BlockerTexture.visible = true
			current_tutorial_index = index
			can_click_to_skip = false
			currently_on_tutorial = true
			tutorial_scenes[index].visible = true
			Globals.tutorial_steps_completed[index] = true
			get_tree().paused = true
			
			await get_tree().create_timer(2).timeout
			%BlockerTexture.visible = false
			can_click_to_skip = true
			
func exit_tutorial_scene():
	tutorial_scenes[current_tutorial_index].visible = false
	currently_on_tutorial = false
	get_tree().paused = false
	
	if current_tutorial_index == 0:
		tutorial_step(1)
	elif current_tutorial_index == 1:
		tutorial_step(2)
		
	if current_tutorial_index == 4:
		tutorial_step(5)
	elif current_tutorial_index == 5:
		tutorial_step(6)
	#elif current_tutorial_index == 6:
		#tutorial_step(7)
	
			
			
	
