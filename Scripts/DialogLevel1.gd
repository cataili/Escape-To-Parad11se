extends Control

signal dialog_finished
@export var default_dialog_group: String = "OpeningDialog"

@onready var background: TextureRect = $Background

@onready var character_sprites: Node = $CharacterSprites
@onready var mc_1: TextureRect = $CharacterSprites/MC_1
@onready var mc_2: TextureRect = $CharacterSprites/MC_2

@onready var camilo_1: TextureRect = $CharacterSprites/Camilo_1
@onready var camilo_2: TextureRect = $CharacterSprites/Camilo_2

@onready var choice_box: Panel = $ChoiceBox
@onready var choice_1: TextureButton = $ChoiceBox/Choice1
@onready var choice_2: TextureButton = $ChoiceBox/Choice2
@onready var choice_3: TextureButton = $ChoiceBox/Choice3


@onready var text_label: Label = $ChoiceBox/Choice1/Button1/TextLabel
@onready var text_label_2: Label = $ChoiceBox/Choice2/Button2/TextLabel2
@onready var text_label_3: Label = $ChoiceBox/Choice3/Button3/TextLabel3

@onready var dialog_box: TextureRect = $DialogBox
@onready var talk_sound: AudioStreamPlayer = $DialogBox/TalkSound
@onready var dialog_text: Label = $DialogBox/Text
@onready var type_timer: Timer = $DialogBox/Type

@onready var name_label: Label = $Name


@onready var next_dialog_button: Button = $NextDialogButton
var dialog_button_focus = false

var current_dialog : int = 0
var current_sprite : int = 0
var current_choice : int = 0
var current_dialog_group : String = "OpeningDialog"

var active_dialogs : Array = []
var choosen_dialog : Array = []
var choosen_index : int  = 0
var is_in_dialog : bool = false
var waiting_for_choice : bool = false

var current_choiceNum : int = 0

var show_prompt_num_2 : int = 1
var show_prompt_num_3 : int = 2

var is_talking: bool = false



#var Dialogs: Array[String] = [
	#"Hello!",
	#"I AM GAY",
	#"THIS IS ME SMILE",
	#"...",
	#"...",
	#"HOW DARE YOU PICK THAT ONE."
#]

var Dialogs = {
	
	#Opening Ready Dialog
	"OpeningDialog" : ["It was just like any other boring day at my office job", 
	"He thinks to himself, finally, the end of the day was coming",
	 "Which means i could finally spend the rest of my day all by myse-",
	 "Heyyy!! What are you doing after work today?",], #4
	#1st choice
	"DialogChoices1A" : ["Oh uh- i have plans you see-", 
	"Hey hey dont give me that shit, i know you're just gonna spend the rest of the night on your shitty computer", 
	"Ok fine fine you've got me, what do you want", 
	"Come outside with me and you'll see, it's fun!"],#4
	
	"DialogChoices2A" : ["Yeah i dont have anything going on", 
	"Okay!!! Come with me then!!", 
	"wait where are we goin-",
	"*He drags him like a dog on a leash out of the office"], #4
	
	"DialogChoices3A" : ["yeah are we gonna go to your place?",
	 "Buy me a drink first!", 
	"Okay but seriously just come with me",
	"*He takes his hand dragging him out of the office*"], #4
	
	#Dialog after choice 1
	"Dialog2" : ["Camillos drags him into a strange alleyway with a tiny door at the end",
	"Despite his suspicions he doesn't care enough to resist",
	"What is there to lose anyway?", "My dead end job? As if."],

}

#1 normal MC
#2 blush MC
# 3 normal Camilo
#4 Smile Camilo
#5 just bg
var SpriteDialogs : Dictionary = {
	#Opening Scene
	"OpeningDialog" : [1, 1, 2, 4],
	#first Choice
	"DialogChoices1A" : [1, 1, 3, 4,],
	"DialogChoices2A" : [2, 1, 1, 4],
	"DialogChoices3A" : [2, 1, 4, 4],
	
	"Dialog2" : [7, 7, 7, 7]
	
}

#var Sprites : Array[int] = [
	#1,
	#1,
	#2,
	#4,
	#2,
	#1,
#]

var Choice_Dialogs : Array[int] = [
	0,
	0,
	0,
	2,
	0,
	0,
]


var Choices = {
	1: [" Yeah I have plans with like, my dog.", " yeah i dont have anything going on", " yeah are we gonna go to your place? (flirt)"],
}



func get_choice(ChoiceArray : Array, choiceNum : int):
	return ChoiceArray[choiceNum]

func choicePrompt(numberOfChoices: int):
	var choicePos = Vector2(363.413, 92.0)
	choice_box.position = choicePos
	if numberOfChoices == 2:
		choice_box.visible = true
		choice_3.visible = false
		choice_3.disabled = true
		#1
		text_label.text = get_choice(Choices[1], 0)
		text_label_2.text = get_choice(Choices[1], 1)
		text_label_3.text = get_choice(Choices[1], 2)
	elif numberOfChoices == 3:
		choice_box.visible = true
		choice_3.visible = true
		choice_3.disabled = false
		#2
		text_label.text = get_choice(Choices[1], 0)
		text_label_2.text = get_choice(Choices[1], 1)
		text_label_3.text = get_choice(Choices[1], 2)
	else:
		print("Number of choices parameter is set to invalid (not 2 or 3)")
		return

func choice_Show(ChoiceNum) -> void:
	if ChoiceNum == 0:
		choice_box.visible = false
		
		var choicePos = Vector2(1434.0, 105.0)
		return
	elif ChoiceNum == 1:
		current_choiceNum += 1
		choicePrompt(2)
	elif ChoiceNum == 2:
		current_choiceNum += 1
		choicePrompt(3)

func change_Sprite(spriteNum) -> void:
	if spriteNum == 1:
		#Both
		bounce(mc_1)
		mc_1.visible = true
		mc_2.visible = false
		dialog_button_focus = true
		name_label.text = "You"
	elif spriteNum == 2:
		bounce(mc_2)
		mc_1.visible = false
		mc_2.visible = true
		dialog_button_focus = true
		name_label.text = "You"
	elif spriteNum == 3:
		bounce(camilo_1)
		#both
		camilo_1.visible = true
		camilo_2.visible = false
		dialog_button_focus = true
		name_label.text = "Camilo"
	elif spriteNum == 4:
		bounce(camilo_2)
		camilo_1.visible = false
		camilo_2.visible = true
		dialog_button_focus = true
		name_label.text = "Camilo"
		
	elif spriteNum == 5:
		#only MC 1
		bounce(mc_1)
		camilo_1.visible = false
		camilo_2.visible = false
		mc_2.visible = false
		mc_1.visible = true
		name_label.text = "You"
		
	elif spriteNum == 6:
		#only MC 2
		bounce(mc_2)
		camilo_1.visible = false
		camilo_2.visible = false
		mc_2.visible = true
		mc_1.visible = false
		name_label.text = "You"
		
	elif spriteNum == 7:
		camilo_1.visible = false
		camilo_1.visible = false
		camilo_2.visible = false
		mc_2.visible = false
		mc_1.visible = false
		name_label.text = "You"
		
func talk(phrase: String) -> void:
	if is_talking == true:
		dialog_text.visible_characters = dialog_text.get_total_character_count()
		return
	is_talking = true
	dialog_text.text = phrase
	var phrase_Leng = phrase.length()
	dialog_text.visible_characters = 0
	for char in range(phrase_Leng):
		if dialog_text.visible_characters >= dialog_text.get_total_character_count():
			break
		type_timer.start()
		await type_timer.timeout
		dialog_text.visible_characters += 1
		
		talk_sound.pitch_scale = randf_range(0.9, 1.10)
		talk_sound.play()
	
	is_talking = false

func bounce(sprite: TextureRect) -> void:
	var orginal_y = sprite.position.y
	
	var tween = create_tween()
	tween.tween_property(
		sprite,
		"position:y",
		orginal_y - 15,
		0.15
	)
	
	tween.tween_property(
		sprite,
		"position:y",
		orginal_y,
		0.15
	)

func start_dialog(dialog_group: String) -> void:
	current_dialog_group = dialog_group
	current_dialog = 0
	active_dialogs = Dialogs[current_dialog_group]
	change_Sprite(SpriteDialogs[current_dialog_group][current_dialog])
	dialog_text.visible = true
	dialog_box.visible = true
	talk(active_dialogs[current_dialog])
	

func _ready() -> void:
	current_dialog = 0
	current_sprite = 0
	current_choice = 0
	current_choiceNum = 0
	
	var group_to_start = default_dialog_group
	
	if Gamestate.current_dialog_group != "":
		group_to_start = Gamestate.current_dialog_group
		Gamestate.current_dialog_group = ""
	
	start_dialog(group_to_start)
	dialog_button_focus = true

func _process(delta: float) -> void:
	
	pass


func next() -> void:
	if is_talking:
		dialog_text.visible_characters = dialog_text.get_total_character_count()
		return

	if not dialog_button_focus:
		return

	if waiting_for_choice:
		return

	current_dialog += 1

	if current_dialog >= active_dialogs.size():

		if current_dialog_group == "WarningEvent":
			dialog_finished.emit()
			return

		if current_dialog_group in ["DialogChoices1A", "DialogChoices2A", "DialogChoices3A"]:
			start_dialog("Dialog2")
			var tween = create_tween()
			tween.tween_property(
				background,
				"modulate",
				Color.BLACK,
				1.0
			)
			return

		if current_dialog_group == "Dialog2":
			Scenetransition.change_scene("res://Levels/card_game_tut.tscn")
			return

		return

	change_Sprite(SpriteDialogs[current_dialog_group][current_dialog])

	if current_dialog_group == "OpeningDialog":
		choice_Show(Choice_Dialogs[current_dialog])

		if Choice_Dialogs[current_dialog] != 0:
			waiting_for_choice = true

	talk(active_dialogs[current_dialog])



func _on_next_dialog_button_pressed() -> void:
	next()


func _on_choice_box_pick_choice(choicePicked) -> void:
	if current_choiceNum == 0:
		return
	if current_choiceNum == 1:
		if choicePicked == 1:
			print("Choice 1 picked")
			current_dialog_group = "DialogChoices1A"
			Gamestate.current_round = 0
		elif choicePicked == 2:
			print("Choice 2 picked")
			current_dialog_group = "DialogChoices2A"
			Gamestate.current_round = 0
		elif choicePicked == 3:
			print("Choice 3 picked")
			current_dialog_group = "DialogChoices3A"
			Gamestate.romanticEnding = true
			Gamestate.current_round = 0
			
	else:
		print("CHOICE NUM NOT RIGHT.")
		return
	Gamestate.current_round = 0
	waiting_for_choice = false
	choice_box.visible = false
	start_dialog(current_dialog_group)
