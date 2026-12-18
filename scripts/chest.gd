extends Node3D

var key : bool
var chest_opened : bool = false
var chest_looted : bool = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var num = randi_range(1,10) # 1-4 is double jump 5-10 is key
	
	if num < 5:
		key = false
	else:
		key = true
		
		
func _on_player_detector_body_entered(body: Node3D) -> void:
	if !chest_opened:
		if body.is_in_group("player"):
			%LidHolder.global_rotation_degrees.x = 90
			if key:
				%Key.visible = true
			else:
				%ExtraDoubleJumpIcon.visible = true
			chest_opened = true


func _on_item_pickup_body_entered(body: Node3D) -> void:
	if !chest_looted:
		if body.is_in_group("player"):
			
			
			if key:
				if body.player_has_key == false:
					%Key.visible = false
					body.get_key()
					%GetItemSFX.play()
					chest_looted = true
					
			else:
				%GetItemSFX.play()
				%ExtraDoubleJumpIcon.visible = false
				body.MAX_JUMPS += 1
				body.jumps += 1
				chest_looted = true
			
		
