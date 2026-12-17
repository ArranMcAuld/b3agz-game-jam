extends Node3D

@export var how_many_possibilities_of_not_choosing_anything : int = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var num = randi_range(0,get_child_count() - 1 + how_many_possibilities_of_not_choosing_anything)
	var random_color = Color(randf(), randf(), randf())
	for i in range(get_child_count()):
		var child = get_child(i)
		if i == num:
			child.modulate = random_color
		else:
			child.queue_free()
			
		
