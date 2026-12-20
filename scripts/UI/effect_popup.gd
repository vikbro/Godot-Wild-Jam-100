extends CanvasLayer

@export var min_show_time := 0.8

var _queue: Array = []
var _showing := false       
var _current_text := ""
var _shown_at := 0.0          

@onready var _popup: Control = $Popup
@onready var _label: Label = $Popup/Label
@onready var _animation: AnimationPlayer = $AnimationPlayer

func _ready() -> void:
	add_to_group("effect_popup") 
	_popup.modulate.a = 0.0        
	Events.player_effect_played.connect(show_effect)

func show_effect(text: String, color: Color = Color.WHITE) -> void:
	var last_text: String = _current_text if _showing else ""
	if not _queue.is_empty():
		last_text = _queue.back()[0]
	if text == last_text:
		return

	_queue.append([text, color])
	if not _showing:
		_show_next()

func time_until_last_shown() -> float:
	if not _showing or _queue.is_empty():
		return 0.0
	var remaining := maxf(0.0, min_show_time - (_now() - _shown_at))
	return remaining + (_queue.size() - 1) * min_show_time

func _show_next() -> void:
	if _queue.is_empty():
		_showing = false
		_current_text = ""
		return

	_showing = true
	var item: Array = _queue.pop_front()
	_current_text = item[0]
	_label.text = item[0]
	_label.add_theme_color_override("font_color", item[1])
	_shown_at = _now()
	_animation.stop()
	_animation.play("pop")

	await get_tree().create_timer(min_show_time, false).timeout

	_show_next()

func _now() -> float:
	return Time.get_ticks_msec() / 1000.0
