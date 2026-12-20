extends CanvasLayer

var busy := false

@onready var _circle: ColorRect = $Circle
@onready var _mat: ShaderMaterial = _circle.material as ShaderMaterial


func change_scene(path: String, duration := 0.6, center := Vector2(0.5, 0.5)) -> void:
	if busy:
		return
	busy = true
	_mat.set_shader_parameter("center", center)
	_set_progress(0.0)
	_circle.visible = true
	_circle.mouse_filter = Control.MOUSE_FILTER_STOP  # block clicks mid-transition
	$AudioStreamPlayer.play()

	var tw := create_tween()
	tw.tween_method(_set_progress, 0.0, 1.0, duration) \
		.set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN)
	await tw.finished

	get_tree().change_scene_to_file(path)
	await get_tree().process_frame
	await get_tree().process_frame

	_mat.set_shader_parameter("center", Vector2(0.5, 0.5))  # open from the middle
	tw = create_tween()
	tw.tween_method(_set_progress, 1.0, 0.0, duration) \
		.set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	await tw.finished

	_circle.visible = false
	_circle.mouse_filter = Control.MOUSE_FILTER_IGNORE
	busy = false


func _set_progress(v: float) -> void:
	_mat.set_shader_parameter("progress", v)
