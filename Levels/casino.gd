extends Control

@onready var character_sprites: Node = $CharacterSprites
@onready var camilo_1: TextureRect = $CharacterSprites/Camilo1
@onready var camilo_2: TextureRect = $CharacterSprites/Camilo2

@onready var bg: TextureRect = $Bg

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
	"WarningEvent" : [
		"...",
		"Oh",
		"Thats not a good combination..",
		"Maybe be more careful?",],
	
	"DebtEvent" : [
		"...",
		"Oh",
		"Thats a Bad Combination",
		"Maybe be more careful?",],
	
	"BlessingEvent" : [
		"...",
		"What the Fuck?",
		"Thats a Great Combination!",
		"Good Job! Keep it up.",],
	
	"LittleLuckEvent" : [
		"...",
		"Oh",
		"Okay",
		"Good Job.",],
	
	"WinEvent": [
		"What??",
		"How did you-",
		"You did it!!",
		"You won!",
	]
}

var SpriteDialogs : Dictionary = {
	#Events
	#bad
	"WarningEvent" : [3, 3, 4, 3],
	"DebtEvent" : [3, 3, 4, 3],
	
	#good
	"BlessingEvent" : [3, 4, 4, 4],
	"LittleLuckEvent" : [3, 4, 4, 4],
	
	#end
	"WinEvent" : [3,4,4,4]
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

func next() -> void:
	if is_talking:
		text.visible_characters = text.get_total_character_count()
		return

	current_dialog += 1

	if current_dialog >= active_dialogs.size():
		if current_dialog_group == "WinEvent" and Gamestate.romanticEnding == true:
			Scenetransition.change_scene("res://Endings/win_romantic.tscn")
		elif current_dialog_group == "WinEvent" and Gamestate.romanticEnding == false:
			Scenetransition.change_scene("res://Endings/win_romantic.tscn")
		else:
			Scenetransition.change_scene("res://Levels/level_cards.tscn")
		return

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
	var group_to_start = Gamestate.current_dialog_group

	if group_to_start == "":
		group_to_start = "WarningEvent"

	Gamestate.current_dialog_group = ""

	start_dialog(group_to_start)
	

func _on_next_dialog_button_pressed() -> void:
	next()
