extends Control

@onready var character_sprites: Node = $CharacterSprites
@onready var camilo_1: TextureRect = $CharacterSprites/Camilo1
@onready var camilo_2: TextureRect = $CharacterSprites/Camilo2

@onready var bg: TextureRect = $Bg
@onready var bg_2: TextureRect = $Bg2

@onready var dialog_box: TextureRect = $DialogBox
@onready var type: Timer = $DialogBox/Type
@onready var talk_sound: AudioStreamPlayer = $DialogBox/TalkSound
@onready var text: Label = $DialogBox/Text
@onready var outline: TextureRect = $DialogBox/Outline
@onready var outline_2: TextureRect = $DialogBox/Outline2
@onready var name_label: Label = $Name

@onready var next_dialog_button: Button = $NextDialogButton

var current_dialog: int = 0
var is_talking: bool = false

var Dialogs = {
	"Tutgame" : [
		"You enter into a strange looking room",
		"Okay! we are here!",
		"You wanna play a game?",
		"...",
		"Great! lets start ill teach you the basics!"],
		
	"Tut2" : [
		"So.",
		"This is a card game, a game about flipping over cards! simple right?",
		"But there is a catch..",
		"You flip 2 cards each round, if the combination of cards you get is good! you get money!",
		"However if the 2 cards you get equal a bad combination, you lose money! or worse..",
		"The SIX cards are what you have to look out for.",
		"The 6s are skull cards, if you pull a skull card your skull meter will go up.",
		"Whats a skull meter?",
		"Well the skulls are your chances, you get 3 chances till you 'lose'",
		"Starting off with the white skull",
		"then the yellow",
		"then the RED",
		"the red means you are on your final 'chance' meaning if you pull another 6, you lose!",
		"oh and! you need to set a goal of money to earn to win",
		"we will just do 11000 for our first one!",
		"also one more quick tip, you dont know what the combinations do until they happen, its completly random!",
		 "the cards get shuffled after you pick 2 cards, so you will always be guessing!",
		"lets finally Start!",
		"go ahead, flip some cards over"
	]
	
}

var SpriteDialogs : Dictionary = {
	"Tutgame" : [5, 4, 4, 3, 4],
	"Tut2" : [3, 3, 4, 3, 3, 3, 3, 4, 3, 4, 4, 3, 3, 4, 4, 3, 3, 4, 4, ]
}

var current_dialog_group: String = ""
var active_dialogs: Array = []
var active_sprites: Array = []

func change_sprite(sprite_num: int) -> void:
	if sprite_num == 3:
		camilo_1.visible = true
		camilo_2.visible = false
		name_label.text = "Camilo"
		bounce(camilo_1)
	elif sprite_num == 4:
		camilo_1.visible = false
		camilo_2.visible = true
		name_label.text = "Camilo"
		bounce(camilo_2)
		
func bounce(sprite: TextureRect) -> void:
	var original_y = sprite.position.y
	var tween = create_tween()
	tween.tween_property(sprite, "position:y", original_y - 15, 0.15)
	tween.tween_property(sprite, "position:y", original_y, 0.15)

func talk(phrase: String) -> void:
	if is_talking:
		text.visible_characters = text.get_total_character_count()
		return

	is_talking = true
	text.text = phrase
	text.visible_characters = 0

	for character in phrase.length():
		if text.visible_characters >= text.get_total_character_count():
			break

		type.start()
		await type.timeout

		text.visible_characters += 1
		
		talk_sound.pitch_scale = randf_range(0.9, 1.10)
		talk_sound.play()
		
	is_talking = false
	
@onready var skull_0: TextureRect = $SkullCounter/Skull0
@onready var skull_1: TextureRect = $SkullCounter/Skull1
@onready var skull_2: TextureRect = $SkullCounter/Skull2
@onready var neg_money: TextureRect = $negMoney
@onready var pos_money: TextureRect = $posMoney
@onready var card_6: TextureButton = $Cards/Card6
@onready var click: AudioStreamPlayer = $Click


func next() -> void:
	click.pitch_scale = randf_range(0.9, 1.1)
	click.play()
	if is_talking:
		text.visible_characters = text.get_total_character_count()
		return

	current_dialog += 1

	if current_dialog >= active_dialogs.size():
		if current_dialog_group == "Tutgame":
			start_dialog("Tut2")
			return

		elif current_dialog_group == "Tut2":
			Scenetransition.change_scene("res://Levels/level_cards.tscn")
			return
			
	if current_dialog_group == "Tutgame":
		if current_dialog == 1:
			bg_2.visible = true
			bg.visible = false
	elif current_dialog_group == "Tut2":
		if current_dialog == 1:
			bg_2.visible = false
			bg.visible = true
		elif current_dialog == 3:
			pos_money.visible = true
		elif  current_dialog == 4:
			pos_money.visible = false
			neg_money.visible = true
		elif current_dialog == 5:
			neg_money.visible = false
		elif current_dialog == 6:
			card_6.visible = true
		elif current_dialog == 7:
			card_6.visible = false
		elif current_dialog == 9:
			skull_0.visible = true
		elif current_dialog == 10:
			skull_0.visible = false
			skull_1.visible = true
		elif current_dialog == 11:
			skull_1.visible = false
			skull_2.visible = true
		elif current_dialog == 12:
			var tween = create_tween()
			tween.tween_property(
				skull_2,
				"modulate:a",
				0,
				2
			)
			
		
		
	change_sprite(active_sprites[current_dialog])
	talk(active_dialogs[current_dialog])

func start_dialog(dialog_group: String) -> void:
	current_dialog_group = dialog_group
	current_dialog = 0

	active_dialogs = Dialogs[current_dialog_group]
	active_sprites = SpriteDialogs[current_dialog_group]

	change_sprite(active_sprites[current_dialog])
	talk(active_dialogs[current_dialog])

func _ready() -> void:
	var group_to_start = "Tutgame"

	Gamestate.current_dialog_group = ""

	start_dialog(group_to_start)
	

func _on_next_dialog_button_pressed() -> void:
	next()
