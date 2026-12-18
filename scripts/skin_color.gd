extends Sprite3D

@export var colors : Array[Color]
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	modulate = colors.pick_random()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
