extends Control

@onready var table: Control = $"."
@onready var card_flip: AudioStreamPlayer = $CardFlip
@onready var time_before_reset: Timer = $TimeBeforeReset

@onready var card_spots: Node = $CardSpots

@onready var card_1: TextureButton = $Cards/Card1
@onready var card_2: TextureButton = $Cards/Card2
@onready var card_3: TextureButton = $Cards/Card3
@onready var card_4: TextureButton = $Cards/Card4
@onready var card_5: TextureButton = $Cards/Card5
@onready var card_6: TextureButton = $Cards/Card6
@onready var card_7: TextureButton = $Cards/Card7
@onready var card_8: TextureButton = $Cards/Card8
@onready var card_9: TextureButton = $Cards/Card9
@onready var card_10: TextureButton = $Cards/Card10
@onready var joker: TextureButton = $Cards/Joker
@onready var back_card: TextureButton = $Cards/Back

@onready var cards = [
	card_1, card_2, card_3, card_4, card_5, card_6, card_7, card_8, card_9, card_10,
	joker
]

# 1, 2, 3, 4, 5, 6, 7, 8, 9, 10 are cards 1-10 
#11 is joker

var combinations = {
	#warnings
	"Card2_Card3": {
		"name": "Warning",
		"money": -500,
		"known": true,
		"dialog": "WarningEvent"
	},
		"Card2_Card9": {
		"name": "Warning",
		"money": -500,
		"known": false,
		"dialog": "WarningEvent"
	},
	"Card4_Card8": {
		"name": "Warning",
		"money": -500,
		"known": false,
		"dialog": "WarningEvent"
	},
	
	
		"Card4_Card9": {
		"name": "Warning",
		"money": -5000,
		"known": false,
		"dialog": "WarningEvent"
	},
	"Card3_Card6": {
		"name": "Warning",
		"money": -500,
		"known": true,
		"dialog": "WarningEvent"
	},
	"Card4_Card6": {
		"name": "Warning",
		"money": -500,
		"known": false,
		"dialog": "WarningEvent"
	},
	"Card5_Card6": {
		"name": "Warning",
		"money": -500,
		"known": false,
		"dialog": "WarningEvent"
	},
	"Card6_Card8": {
		"name": "Warning",
		"money": -500,
		"known": false,
		"dialog": "WarningEvent"
	},
	"Card6_Card9": {
		"name": "Warning",
		"money": -500,
		"known": false,
		"dialog": "WarningEvent"
	},
	"Card2_Card6": {
		"name": "Warning",
		"money": -500,
		"known": false,
		"dialog": "WarningEvent"
	},
	"Card6_Card7": {
		"name": "Warning",
		"money": -500,
		"known": false,
		"dialog": "WarningEvent"
	},

	#debt
	"Card1_Card6": {
		"name": "Debt",
		"money": -1150,
		"known": false,
		"dialog": "DebtEvent"
	},
	"Card6_Joker": {
		"name": "Debt",
		"money": -1000,
		"known": false,
		"dialog": "DebtEvent"
	},
	"Card6_Card10": {
		"name": "Debt",
		"money": -1000,
		"known": false,
		"dialog": "DebtEvent"
	},
		"Card4_Card5": {
		"name": "Debt",
		"money": -1000,
		"known": false,
		"dialog": "DebtEvent"
	},
	
	"Card2_Card5": {
		"name": "Debt",
		"money": -1000,
		"known": false,
		"dialog": "DebtEvent"
	},
	
	"Card3_Joker": {
		"name": "Debt",
		"money": -1000,
		"known": false,
		"dialog": "DebtEvent"
	},

	#blessing
	"Card1_Card10": {
		"name": "Blessing",
		"money": 2000,
		"known": false,
		"dialog": "BlessingEvent"
	},
	"Card1_Joker": {
		"name": "Blessing",
		"money": 2000,
		"known": false,
		"dialog": "BlessingEvent"
	},
	"Card7_Joker": {
		"name": "Blessing",
		"money": 2000,
		"known": false,
		"dialog": "BlessingEvent"
	},
	"Card10_Joker": {
		"name": "Blessing",
		"money": 2000,
		"known": false,
		"dialog": "BlessingEvent"
	},
	"Card2_Joker": {
		"name": "Blessing",
		"money": 2000,
		"known": false,
		"dialog": "BlessingEvent"
	},
	"Card8_Joker": {
		"name": "Blessing",
		"money": 2000,
		"known": false,
		"dialog": "BlessingEvent"
	},
	"Card3_Card7": {
		"name": "Blessing",
		"money": 2000,
		"known": false,
		"dialog": "BlessingEvent"
	},
	"Card4_Joker": {
		"name": "Blessing",
		"money": 2000,
		"known": false,
		"dialog": "BlessingEvent"
	},
	"Card5_Card10": {
		"name": "Blessing",
		"money": 2000,
		"known": false,
		"dialog": "BlessingEvent"
	},


	#little luck
	"Card1_Card2": {
		"name": "A Little Luck",
		"money": 1000,
		"known": true,
		"dialog": "LittleLuckEvent"
	},
	"Card1_Card3": {
		"name": "A Little Luck",
		"money": 1000,
		"known": true,
		"dialog": "LittleLuckEvent"
	},
	"Card4_Card7": {
		"name": "A Little Luck",
		"money": 1000,
		"known": true,
		"dialog": "LittleLuckEvent"
	},
	"Card5_Card7": {
		"name": "A Little Luck",
		"money": 1000,
		"known": true,
		"dialog": "LittleLuckEvent"
	},
	"Card2_Card7": {
		"name": "A Little Luck",
		"money": 1000,
		"known": false,
		"dialog": "LittleLuckEvent"
	},
	"Card3_Card8": {
		"name": "A Little Luck",
		"money": 1000,
		"known": false,
		"dialog": "LittleLuckEvent"
	},
	"Card5_Card8": {
		"name": "A Little Luck",
		"money": 1000,
		"known": false,
		"dialog": "LittleLuckEvent"
	},
	"Card1_Card4": {
		"name": "A Little Luck",
		"money": 1000,
		"known": false,
		"dialog": "LittleLuckEvent"
	},
	"Card3_Card9": {
		"name": "A Little Luck",
		"money": 1000,
		"known": false,
		"dialog": "LittleLuckEvent"
	},
	"Card7_Card8": {
		"name": "A Little Luck",
		"money": 1000,
		"known": false,
		"dialog": "LittleLuckEvent"
	},
	"Card8_Card9": {
		"name": "A Little Luck",
		"money": 1000,
		"known": false,
		"dialog": "LittleLuckEvent"
	},
	"Card1_Card5": {
		"name": "A Little Luck",
		"money": 1000,
		"known": false,
		"dialog": "LittleLuckEvent"
	},
	"Card2_Card4": {
		"name": "A Little Luck",
		"money": 1000,
		"known": false,
		"dialog": "LittleLuckEvent"
	},
	"Card3_Card5": {
		"name": "A Little Luck",
		"money": 1000,
		"known": false,
		"dialog": "LittleLuckEvent"
	},

	"Card7_Card9": {
		"name": "A Little Luck",
		"money": 1000,
		"known": false,
		"dialog": "LittleLuckEvent"
	},
	"Card8_Card10": {
		"name": "A Little Luck",
		"money": 1000,
		"known": false,
		"dialog": "LittleLuckEvent"
	}
}


var currentCards : Array = [
	
]
var selectedCards : Array = [

]

var selectedCardNames : Array = []
var card_buttons : Array = []
var card_faces : Dictionary = {}
var can_pick : bool = true

var game_over : bool = false
var game_won : bool = false

@onready var card_template: TextureButton = $CardTemplate

func get_combination_key() -> String:
	var names = selectedCardNames.duplicate()
	names.sort_custom(func(a, b): return str(a) < str(b))
	return "_".join(names)
@onready var current_money: Label = $CurrentMoney
@onready var target_money: Label = $TargetMoney
@onready var money_loss: TextureRect = $MoneyLoss
@onready var money_gain: TextureRect = $MoneyGain
@onready var time_before_switch: Timer = $TimeBeforeSwitch
@onready var money_gain_sound: AudioStreamPlayer = $MoneyGainSound
@onready var money_loss_sound: AudioStreamPlayer = $MoneyLossSound
@onready var combination_get: AudioStreamPlayer = $CombinationGet

func check_combination() -> void:
	var dialog_to_play : String = ""
	var key = get_combination_key()
	
	if combinations.has(key):
		var combination = combinations[key]
		var moneyBefore = Gamestate.money
		Gamestate.money += combination["money"]
		print(Gamestate.money, combination)

		var moneyText = "Money: " + str(Gamestate.money)
		current_money.text = moneyText
		if moneyBefore > Gamestate.money:
			money_gain.visible = false
			money_loss.visible = true
			var tween = create_tween()
			money_loss_sound.play()
			tween.tween_property(money_loss, "modulate:a", 0, 2)
		if moneyBefore < Gamestate.money:
			money_loss.visible = false
			money_gain.visible = true
			var tween = create_tween()
			money_gain_sound.play()
			tween.tween_property(money_gain, "modulate:a", 0, 2)
		
		if combination.has("dialog"):
			dialog_to_play = combination["dialog"]
		
		if not combination["known"]:
			if not Gamestate.known_combinations.has(key):
				Gamestate.known_combinations.append(key)
				print("new combination found")
		
		if Gamestate.money >= Gamestate.target_money:
			game_won = true
			Gamestate.money = 0
			current_money.text = "Money: " + str(Gamestate.money)
			dialog_to_play = "WinEvent"
			print("WIN")
	else:
		print("No combniation")
	if dialog_to_play != "":
		Gamestate.current_dialog_group = dialog_to_play
		Gamestate.saved_selected_cards.clear()
		Gamestate.saved_selected_card_names.clear()

		for card in selectedCards:
			Gamestate.saved_selected_cards.append(card_faces[card].name)
		Gamestate.returning_from_dialogue = true
		time_before_switch.start()
		combination_get.play()
		await time_before_switch.timeout
		Scenetransition.change_scene("res://Levels/casino.tscn")
		
func play_dialog(dialog_scene: String) -> void:
	Gamestate.returning_from_dialogue = true
	Scenetransition.change_scene(dialog_scene)

func randomCard(array: Array) -> TextureButton:
	var acards = array.duplicate()

	if Gamestate.current_round < 5:
		acards.erase(card_6)

	for card in currentCards:
		acards.erase(card)

	if acards.is_empty():
		acards = array.duplicate()
		if Gamestate.current_round < 5:
			acards.erase(card_6)


	return acards.pick_random()

func resetRound() -> void:
	for card in selectedCards:
		changeTexture(card, back_card)

	currentCards.clear()
	selectedCardNames.clear()

	for card in card_buttons:
		var random = randomCard(cards)
		card_faces[card] = random
		currentCards.append(random)

	selectedCards.clear()
	can_pick = true
@onready var skull_counter: Control = $SkullCounter
@onready var skull_0: TextureRect = $SkullCounter/Skull0
@onready var skull_1: TextureRect = $SkullCounter/Skull1
@onready var skull_2: TextureRect = $SkullCounter/Skull2
@onready var _6_card: AudioStreamPlayer = $"6card"

func check_death_card() -> void:
	if selectedCardNames.has("Card6"):
		Gamestate.current_sixes += 1
		update_skull_counter()
		_6_card.play()
		if Gamestate.current_sixes >= Gamestate.max_sixes:
			game_over = true
			print("DEATH ENDING")
		
		
func die() -> void:
	Gamestate.current_dialog_group = ""
	Gamestate.returning_from_dialogue = false

	if Gamestate.romanticEnding == true:
		Scenetransition.change_scene("res://Endings/death_ending_2.tscn")
	else:
		#Scenetransition.change_scene("res://Endings/death_ending.tscn")
		Scenetransition.change_scene("res://Endings/death_ending_2.tscn")
		#REMOVE
func update_skull_counter() -> void:
	skull_0.visible = Gamestate.current_sixes == 0
	skull_1.visible = Gamestate.current_sixes == 1
	skull_2.visible = Gamestate.current_sixes == 2
	if Gamestate.current_sixes == 3:
		die()
		
		
	
func selectCard(card: TextureButton) -> void:
	if not can_pick:
		return
	if card in selectedCards:
		return
	changeTexture(card, card_faces[card])
	selectedCards.append(card)
	selectedCardNames.append(card_faces[card].name)
	
	if selectedCards.size() == 2:
		
		can_pick = false
		Gamestate.current_round += 1
		check_death_card()
		if game_over:
			return
		check_combination()

		if game_won:
			return

		if Gamestate.current_dialog_group != "":
			return

		time_before_reset.start()
		await time_before_reset.timeout
		resetRound()
			

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	die()
	update_skull_counter()
	current_money.text = "Money: " + str(Gamestate.money)
	for cardSpot : TextureButton in card_spots.get_children():
		var dupedCardTemp = card_template.duplicate()
		dupedCardTemp.position = cardSpot.position
		table.add_child(dupedCardTemp)
		dupedCardTemp.visible = true
		dupedCardTemp.mouse_filter = Control.MOUSE_FILTER_STOP
		dupedCardTemp.disabled = false
		var random = randomCard(cards)
		card_faces[dupedCardTemp] = random
		currentCards.append(random)

		dupedCardTemp.pressed.connect(selectCard.bind(dupedCardTemp))
		card_buttons.append(dupedCardTemp)
		
	if Gamestate.returning_from_dialogue:
		Gamestate.returning_from_dialogue = false
		can_pick = false

		for card in card_buttons:
			var card_name = card_faces[card].name

			if card_name in Gamestate.saved_selected_cards:
				changeTexture(card, card_faces[card])
				selectedCards.append(card)
				selectedCardNames.append(card_name)

		await get_tree().create_timer(2.0).timeout

		Gamestate.saved_selected_cards.clear()
		resetRound()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func changeTexture(card : TextureButton, texture : TextureButton) -> void:

	card.texture_normal = texture.texture_normal
	card.texture_pressed = texture.texture_pressed
	card.texture_hover = texture.texture_hover
	card.texture_disabled = texture.texture_disabled
	card.texture_focused = texture.texture_focused
	
	var orgscale = Vector2(1, 1)
	var tween = create_tween()
	tween.tween_property(
		card,
		"scale",
		orgscale + Vector2(0.1, 0.1),
		0.15,
	)
	
	tween.tween_property(
		card,
		"scale",
		orgscale,
		0.15,
	)
	
	card_flip.pitch_scale = randf_range(0.90, 1.10)
	card_flip.play()

func _on_card_template_pressed() -> void:
	pass
