extends Panel

signal pickChoice

@onready var choice_1: TextureButton = $Choice1
@onready var choice_2: TextureButton = $Choice2
@onready var choice_3: TextureButton = $Choice3
@onready var button_1: TextureButton = $Choice1/Button1
@onready var button_2: TextureButton = $Choice2/Button2
@onready var button_3: TextureButton = $Choice3/Button3



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_button_1_pressed() -> void:
	emit_signal("pickChoice", 1)


func _on_button_2_pressed() -> void:
	emit_signal("pickChoice", 2)


func _on_button_3_pressed() -> void:
	emit_signal("pickChoice", 3)
