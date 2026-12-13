extends CanvasLayer

var is_transitioning: bool = false

var fade_rect: ColorRect


func _ready() -> void:
	layer = 100

	fade_rect = ColorRect.new()
	fade_rect.color = Color.BLACK
	fade_rect.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	fade_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	fade_rect.modulate.a = 0.0
	add_child(fade_rect)


func change_scene(scene_path: String) -> void:
	if is_transitioning:
		return
	is_transitioning = true
	var tween = create_tween()
	tween.tween_property(fade_rect, "modulate:a", 1.0, 0.5)

	await tween.finished
	get_tree().change_scene_to_file(scene_path)

	await get_tree().scene_changed
	var fade_back = create_tween()
	
	fade_back.tween_property(fade_rect, "modulate:a", 0.0, 0.5)
	await fade_back.finished
	is_transitioning = false
