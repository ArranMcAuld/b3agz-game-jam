extends Node

var score : int = 0
var current_quota : int = 5
var quota_index : int = 0
var all_quotas : Array[int] = [5,10,20,40]
var time_per_quota : float = 180
var incorrect_score : int = 0

var timer : Timer
var accuracy : float
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	%HSlider.min_value = 0
	timer = Timer.new()
	timer.wait_time = time_per_quota
	timer.one_shot = true
	timer.autostart = true
	timer.timeout.connect(_on_timer_timeout)
	
	add_child(timer)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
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
		if accuracy > 69:
			quota_index += 1
			current_quota = all_quotas[quota_index]
			restart_timer()
		else:
			lose("You were not accurate enough. You need to have an accuracy over 70% by the end of each quota.")
		
	

func restart_timer():
	timer.start()
	
	
	
	
func _on_timer_timeout() -> void:
	pass # player loses
	
func lose(lose_message : String):
	print(lose_message)
