extends Node3D

@export var colors : Array[Color]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var num = randi_range(0,get_child_count() - 1)
	var random_color = colors.pick_random()
	for i in range(get_child_count()):
		var child = get_child(i)
		if i == num:
			child.modulate = random_color
		else:
			child.queue_free()
			
		
