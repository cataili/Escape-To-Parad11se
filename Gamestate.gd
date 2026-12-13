extends Node

var target_money: int = 11000
var money: int = 0

var current_sixes: int = 0
var max_sixes: int = 3

var current_round : int = 0

var known_combinations: Array = []

var returning_from_dialogue: bool = false

var current_story_scene: String = ""
var current_dialog_group: String = ""
var next_scene: String = ""

var return_scene: String = ""
var dialogue_to_play: String = ""

var saved_selected_cards: Array = []
var saved_selected_card_names: Array = []

var romanticEnding : bool = false
