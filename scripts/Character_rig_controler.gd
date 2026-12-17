extends Node

#every possible emotion we support
enum Character_rig_emotions
{
	Neutral,
	Happy,
	Shocked,
	Sad,
	Angry,
	Disapointed,
}

static var Current_character = ''
static var Current_character_index = 0
static var Current_character_timer = 0
static var Current_character_reset = 0

static var Current_emotion = Character_rig_emotions.Neutral

#Internal text version
static var Internal_text = ""

static var Is_talking = false

static var skeleton = null
static var Mouth_object = null
static var  Mouth_object_mat = null

static var Curr_second = 0
static var prev_second = 0

static var Character_atlass = null

#character to mouth for lipsync
func character_to_mouth_index(Character :String) -> float:
	var Character_capitalised = Character.capitalize()
	
	#Toby fox ahhh code
	match Character_capitalised:
		"A":
			return 0
		"I":
			return 0
		"E":
			return 1
		"C":
			return 1
		"S":
			return 1
		"N":
			return 1
		"K":
			return 1
		"Z":
			return 1
		"J":
			return 1
		"L":
			return 2
		"O":
			return 3
		"R": 
			return 3
		"W":
			return 3
		"Q":
			return 3
		" ":
			return 4
		"M":
			return 4
		"P":
			return 4
		"B":
			return 4
		"F":
			return 5
		"V":
			return 5
	
	#fallback
	return 4

func Emotion_to_mouth_type_index(Emotion :int) -> float:
	match Emotion:
		Character_rig_emotions.Neutral:
			return 1
		Character_rig_emotions.Happy:
			return 0
		Character_rig_emotions.Shocked:
			return 1
		Character_rig_emotions.Sad:
			return 2
		Character_rig_emotions.Angry:
			return 2
		Character_rig_emotions.Disapointed:
			return 2
	return 1

static func Set_talking_speed(speed :int) -> void:
	Current_character_reset = speed
	Current_character_timer = speed

static func Set_emotion(emotion :int) -> void:
	Current_emotion = emotion
	Mouth_object_mat.set_shader_parameter("mouth_type", emotion)
	
	#TODO Make Eyebrows move into correct positions

static func Start_talking(text: String,emotion :int, speed :int) -> void:
	Set_talking_speed(speed)
	
	Internal_text = " "+text
	
	Is_talking = true
	
	Set_emotion(emotion)

static func End_talking() -> void:
	Is_talking = false

func _ready() -> void:
	
	skeleton = get_node("Armature/Skeleton3D")
	Mouth_object = get_node("Armature/Skeleton3D/Mouth")
	Mouth_object_mat = Mouth_object.get_active_material(1)
	
	Curr_second = Time.get_ticks_msec()
	prev_second = Curr_second
	
	#Load_character_atlas("res://art_assets/Character_rig/Character_atlases/Character atlas preset.png")

static func Load_character_atlas(Atlass_File_name: String) -> void:
	if Character_atlass != null:
		Character_atlass = null
	
	Character_atlass = load(Atlass_File_name)
	
	for Node: Node3D in skeleton.get_children():
		if Node.get_class() == "MeshInstance3D":
			var material = Node.material_override
			if material != null:
				material.set_shader_parameter("Texture", Character_atlass)

func _process(delta: float) -> void:
	
	Curr_second = Time.get_ticks_msec()
	
	if !Is_talking:
		pass
		return
	
	#automatically ending sentences
	if Internal_text.length() < Current_character_index:
		End_talking()
		pass
		return
	
	var second_passed = Curr_second-prev_second
	
	if Current_character_timer <= 0:
		Current_character_timer = Current_character_reset
		Current_character_index = Current_character_index + 1
	else:
		if second_passed != 0:
			Current_character_timer = Current_character_timer - 1
		pass
		return
	
	prev_second = Curr_second
	
	Current_character = Internal_text.substr(Current_character_index, 1)
	#print("Said Character:"+Current_character)
	
	var mouth = character_to_mouth_index(Current_character)
	var Emotion_index = Emotion_to_mouth_type_index(Current_emotion)
	
	Mouth_object_mat.set_shader_parameter("mouth_type", Emotion_index)
	Mouth_object_mat.set_shader_parameter("mouth_frame", mouth)
	
func _exit_tree():
	Character_atlass = null
