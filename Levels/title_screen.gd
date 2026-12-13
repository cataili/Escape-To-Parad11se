extends Control
@onready var play: TextureButton = $Title/Play
@onready var load: TextureButton = $Title/Load
@onready var credits: TextureButton = $Title/Credits

@onready var play_button: Button = $Title/Play/PlayButton
@onready var load_button: Button = $Title/Load/LoadButton
@onready var credits_button: Button = $Title/Credits/CreditsButton

var orgvalue

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

#button pressed stuff

func _on_play_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Levels/level_1.tscn")

func _on_load_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Levels/level_1.tscn")

func _on_credits_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Levels/credits_scene.tscn")

#hover effects
func change_color(button : Button) -> void:
	button.modulate.a = .20
	
func change_back(button : Button) -> void:
	button.modulate.a = 0

func _on_play_button_mouse_entered() -> void:
	change_color(play_button)
	
func _on_play_button_mouse_exited() -> void:
	change_back(play_button)
	
func _on_load_button_mouse_entered() -> void:
	change_color(load_button)

func _on_load_button_mouse_exited() -> void:
	change_back(load_button)

func _on_credits_button_mouse_entered() -> void:
	change_color(credits_button)

func _on_credits_button_mouse_exited() -> void:
	change_back(credits_button)
