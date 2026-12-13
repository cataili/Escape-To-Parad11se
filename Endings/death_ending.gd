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
	"End1" : [
		"...",
		"Camilos face turns dark",
		"He rummaged around in his pocket grasping around for something until he finds it",
		"He pulls out a knife ",
		" here, its just how the game works",
		"he plunges a knife into your stomach",
		"your vision fades to black"],

}

var SpriteDialogs : Dictionary = {
	#Events
	"End1": [5, 5, 5, 5, 5,5,5]
}

var current_dialog_group: String = ""
var active_dialogs: Array = []
var active_sprites: Array = []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var group_to_start = Gamestate.current_dialog_group

	if group_to_start == "":
		group_to_start = "End1"

	Gamestate.current_dialog_group = ""

	start_dialog(group_to_start)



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
	elif sprite_num == 5:
		camilo_1.visible = false
		camilo_2.visible = false
		name_label.text = "You"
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
@onready var bg_2: ColorRect = $Black
@onready var time_till_credits: Timer = $TimeTillCredits

func next() -> void:
	if is_talking:
		text.visible_characters = text.get_total_character_count()
		return

	current_dialog += 1
	

	if current_dialog >= active_dialogs.size():
		if current_dialog_group == "End1":
			var tween = create_tween()
			tween.tween_property(bg_2, "modulate:a", 0, 3)
			var tween2 = create_tween()
			tween2.tween_property(dialog_box, "modulate:a", 0, 3)
			var tween3 = create_tween()
			tween3.tween_property(name_label, "modulate:a", 0, 3)
			
			time_till_credits.start()
			await time_till_credits.timeout
			Scenetransition.change_scene("res://Levels/credits_scene.tscn")
			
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


	

func _on_next_dialog_button_pressed() -> void:
	next()
