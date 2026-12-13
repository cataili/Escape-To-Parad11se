extends Control
@onready var black: Panel = $Black
@onready var scroll: Control = $Black/Scroll
@onready var time_before_scroll: Timer = $TimeBeforeScroll
@onready var time_after_end: Timer = $TimeAfterEnd

const SCROLL_SPEED = 0.25

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	time_before_scroll.start()
	await time_before_scroll.timeout
	var tween = create_tween()
	time_after_end.start()
	tween.tween_property(
		scroll, 
		"position:y",
		-2523.0,
		28,
	)
	await time_after_end.timeout
	get_tree().change_scene_to_file("res://Levels/title_screen.tscn")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
