extends Control

@onready var character_sprites: Node = $CharacterSprites

@onready var choice_box: Panel = $ChoiceBox
@onready var choice_1: TextureButton = $ChoiceBox/Choice1
@onready var choice_2: TextureButton = $ChoiceBox/Choice2
@onready var choice_3: TextureButton = $ChoiceBox/Choice3

@onready var text_label: Label = $ChoiceBox/Choice1/Button1/TextLabel
@onready var text_label_2: Label = $ChoiceBox/Choice2/Button2/TextLabel2
@onready var text_label_3: Label = $ChoiceBox/Choice3/Button3/TextLabel3

@onready var background: TextureRect = $Bg
@onready var background_2: TextureRect = $Bg2
@onready var bg_3: TextureRect = $Bg3

@onready var dialog_box: TextureRect = $DialogBox
@onready var dialog_text: Label = $DialogBox/Text
@onready var type_timer: Timer = $DialogBox/Type
@onready var talk_sound: AudioStreamPlayer = $DialogBox/TalkSound

@onready var name_label: Label = $Name
@onready var next_dialog_button: Button = $NextDialogButton

@onready var mc_1: TextureRect = $CharacterSprites2/MC_1
@onready var mc_2: TextureRect = $CharacterSprites2/MC_2
@onready var camilo_1: TextureRect = $CharacterSprites2/Camilo_1
@onready var camilo_2: TextureRect = $CharacterSprites2/Camilo_2


var current_dialog: int = 0
var current_choiceNum: int = 0

var current_dialog_group: String = ""

var active_dialogs: Array = []
var active_sprites: Array = []

var dialog_button_focus: bool = false
var waiting_for_choice: bool = false
var is_talking: bool = false


var Choices = {
	1: ["Kiss him?", "Move away"]
}


var Dialogs = {

	"End1": [
		"I'll be right back!",
		"...",
		"You wait patiently for Camilo to come back",
		"Camilo jumps out into the light suddenly",
        "Camilo leans in close to him"
	],

	"EndKiss": [
        "..."
	],
	
	"EndKissDeath": [
		"However he starts to feel a sharp stinging sensation in his mouth",
		"All of sudden he screams out in pain",
		"What the hell?",
		"Theres always a risk in playing this game",
		"He rubs his cheek until he realizes just how far the wounds go, and the razorblades lodged into his mouth. He sees light and passes out"
	],

	"EndNo": [
        "Sorry.."
	]
}


var SpriteDialogs: Dictionary = {

	"End1": [4, 7, 7, 4, 4],
	"EndKiss": [7],
	"EndNo": [7],
	"EndKissDeath": [7, 7, 7, 7, 7, ]

}


func get_choice(ChoiceArray: Array, choiceNum: int):
	return ChoiceArray[choiceNum]


func choicePrompt(numberOfChoices: int):

	var choicePos = Vector2(363.413, 92.0)
	choice_box.position = choicePos
	if numberOfChoices == 2:
		choice_box.visible = true

		choice_3.visible = false
		choice_3.disabled = true

		text_label.text = get_choice(Choices[1], 0)
		text_label_2.text = get_choice(Choices[1], 1)

	elif numberOfChoices == 3:

		choice_box.visible = true

		choice_3.visible = true
		choice_3.disabled = false

		text_label.text = get_choice(Choices[1], 0)
		text_label_2.text = get_choice(Choices[1], 1)
		text_label_3.text = get_choice(Choices[1], 2)

	else:
		print("Invalid number of choices")
		return


func choice_Show(ChoiceNum) -> void:

	if ChoiceNum == 0:

		choice_box.visible = false
		return

	elif ChoiceNum == 1:

		current_choiceNum += 1
		choicePrompt(2)

	elif ChoiceNum == 2:

		current_choiceNum += 1
		choicePrompt(2)


func bounce(sprite: TextureRect) -> void:

	var original_y = sprite.position.y

	var tween = create_tween()

	tween.tween_property(
		sprite,
		"position:y",
		original_y - 15,
		0.15
	)

	tween.tween_property(
		sprite,
		"position:y",
		original_y,
		0.15
	)


func change_Sprite(spriteNum) -> void:

	if spriteNum == 1:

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

		bounce(mc_1)

		camilo_1.visible = false
		camilo_2.visible = false
		mc_2.visible = false
		mc_1.visible = true

		name_label.text = "You"

	elif spriteNum == 6:

		bounce(mc_2)

		camilo_1.visible = false
		camilo_2.visible = false
		mc_2.visible = true
		mc_1.visible = false

		name_label.text = "You"

	elif spriteNum == 7:

		camilo_1.visible = false
		camilo_2.visible = false
		mc_2.visible = false
		mc_1.visible = false

		name_label.text = "You"


func talk(phrase: String) -> void:

	if is_talking:

		dialog_text.visible_characters = dialog_text.get_total_character_count()
		return

	is_talking = true

	dialog_text.text = phrase
	dialog_text.visible_characters = 0

	for character in range(phrase.length()):

		if dialog_text.visible_characters >= dialog_text.get_total_character_count():
			break

		type_timer.start()
		await type_timer.timeout

		dialog_text.visible_characters += 1

		talk_sound.pitch_scale = randf_range(0.9, 1.10)
		talk_sound.play()

	is_talking = false


func start_dialog(dialog_group: String) -> void:

	current_dialog_group = dialog_group
	current_dialog = 0

	active_dialogs = Dialogs[current_dialog_group]
	active_sprites = SpriteDialogs[current_dialog_group]

	change_Sprite(active_sprites[current_dialog])

	dialog_text.visible = true
	dialog_box.visible = true

	talk(active_dialogs[current_dialog])


func _ready() -> void:

	current_dialog = 0
	current_choiceNum = 0

	choice_box.connect("pickChoice", _on_choice_box_pick_choice)

	var group_to_start = Gamestate.current_dialog_group

	if group_to_start == "":
		group_to_start = "End1"
	Gamestate.current_dialog_group = ""
	start_dialog(group_to_start)
	dialog_button_focus = true
@onready var kiss_timer: Timer = $KissTimer
@onready var time_till_credits: Timer = $TimeTillCredits
@onready var time_end_kiss: Timer = $TimeEndKiss
@onready var fish: TextureRect = $Fish

func next() -> void:
	fish.visible = false
	mc_1.visible = false
	mc_2.visible = false
	if is_talking:
		dialog_text.visible_characters = dialog_text.get_total_character_count()
		return

	if not dialog_button_focus:
		return

	if waiting_for_choice:
		return

	current_dialog += 1

	if current_dialog >= active_dialogs.size():

		if current_dialog_group == "End1":
			choice_Show(2)
			waiting_for_choice = true
			return

		if current_dialog_group == "EndNo":
			Scenetransition.change_scene("res://Endings/death_ending.tscn")
			return

		elif current_dialog_group == "EndKiss":
			
			camilo_1.visible = false
			camilo_2.visible = false

			dialog_box.visible = false
			name_label.visible = false

			background.visible = true
			mc_1.visible = false
			mc_2.visible = false
			var tween = create_tween()
			tween.tween_property(bg_3, "modulate:a", 0, 3.0)
			await tween.finished


			kiss_timer.start()
			await kiss_timer.timeout

			background.visible = false
			background_2.visible = true

			time_end_kiss.start()
			await time_end_kiss.timeout

			start_dialog("EndKissDeath")
			return

		elif current_dialog_group == "EndKissDeath":
			mc_1.visible = false
			mc_2.visible = false
			fish.visible = true
			var tween = create_tween()
			tween.tween_property(fish, "modulate:a", 1, 1)
			time_till_credits.start()
			await time_till_credits.timeout

			Scenetransition.change_scene("res://Levels/credits_scene.tscn")
			return

		return

	change_Sprite(active_sprites[current_dialog])

	talk(active_dialogs[current_dialog])

func _on_next_dialog_button_pressed() -> void:

	next()


func _on_choice_box_pick_choice(choicePicked) -> void:

	if current_choiceNum == 0:
		return

	if current_choiceNum == 1:

		if choicePicked == 1:

			print("Choice 1 picked")
			current_dialog_group = "EndKiss"

		elif choicePicked == 2:

			print("Choice 2 picked")
			current_dialog_group = "EndNo"

		Gamestate.current_round = 0

	else:

		print("CHOICE NUM NOT RIGHT.")
		return

	waiting_for_choice = false

	choice_box.visible = false

	start_dialog(current_dialog_group)
