extends Node3D

func _ready() -> void:
	var character_rig = get_node("Character")
	
	var character_rig_script = character_rig.get_script()
	
	#Emotion for our character
	var Emotion = character_rig_script.Character_rig_emotions.Angry
	
	#Text,Emotion,Reading speed
	
	#Text: The text to lipsync
	#Emotion: Emotion for the character to have on their face
	#Reading speed: How fast does the character read
	character_rig_script.Start_talking("The quick brown fox jumps over the lazy dog",Emotion, 10)
	
	#The argument is to the path file to the Atlass texture
	character_rig_script.Load_character_atlas("res://art_assets/Character_rig/Character_atlases/Player character rig atlas.png")
