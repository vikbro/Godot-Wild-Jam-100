extends Button


@export var hover_scale := 1.12
@export var wobble_degrees := 3.0
@export var wobble_time := 1.4
## Delay for the pop-in when the menu opens. Set it to -1 to turn the pop-in off.
@export var pop_in_delay := 0.0
## Moves the Label down while pressed, so the text sinks with the button.
@export var buttonPressAudio:AudioStreamPlayer
@export var label_press_offset := 4.0

var _scale_tween: Tween
var _rot_tween: Tween
var _spinning := false

@onready var _label: Label = get_node_or_null("Label")

func _ready() -> void:
	# Hovering with the mouse = focusing, so mouse and keyboard/pad look the same.
	mouse_entered.connect(grab_focus)
	mouse_exited.connect(release_focus)
	focus_entered.connect(_on_focus_entered)
	focus_exited.connect(_on_focus_exited)
	button_down.connect(_on_button_down)
	button_up.connect(_on_button_up)
	pressed.connect(_on_pressed)

	if pop_in_delay >= 0.0:
		scale = Vector2.ZERO
		_tween_scale(1.0, 0.7, Tween.TRANS_ELASTIC, pop_in_delay)
	_start_wobble()

func _on_focus_entered() -> void:
	print("here")
	_tween_scale(hover_scale, 0.5, Tween.TRANS_ELASTIC)

func _on_focus_exited() -> void:
	_tween_scale(1.0, 0.35, Tween.TRANS_BACK)

func _on_button_down() -> void:
#	Add SFX
	_tween_scale(0.9, 0.07, Tween.TRANS_QUAD)
	if _label:
		_label.position.y += label_press_offset

func _on_button_up() -> void:
	if _label:
		_label.position.y -= label_press_offset
	if not _spinning:   # released outside the button: just settle back
		_tween_scale(hover_scale if has_focus() else 1.0, 0.4, Tween.TRANS_ELASTIC)

func _on_pressed() -> void:
	buttonPressAudio.play()
	_spinning = true
	if _scale_tween:
		_scale_tween.kill()
	_scale_tween = create_tween()
	_scale_tween.tween_property(self, "scale", Vector2.ONE * 1.2, 0.25) \
		.set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	_scale_tween.tween_property(self, "scale", Vector2.ONE * hover_scale, 0.3)
	if _rot_tween:
		_rot_tween.kill()
	_rot_tween = create_tween()
	_rot_tween.tween_property(self, "rotation", rotation + TAU, 0.5) \
		.set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	_rot_tween.tween_callback(_start_wobble)

func _start_wobble() -> void:
	_spinning = false
	if _rot_tween:
		_rot_tween.kill()
	rotation = wrapf(rotation, -PI, PI)
	var a := deg_to_rad(wobble_degrees)
	_rot_tween = create_tween().set_loops()
	_rot_tween.tween_property(self, "rotation", a, wobble_time) \
		.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	_rot_tween.tween_property(self, "rotation", -a, wobble_time) \
		.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)

func _tween_scale(target: float, time: float, trans: Tween.TransitionType, delay := 0.0) -> void:
	if _scale_tween:
		_scale_tween.kill()
	_scale_tween = create_tween()
	if delay > 0.0:
		_scale_tween.tween_interval(delay)
	_scale_tween.tween_property(self, "scale", Vector2.ONE * target, time) \
		.set_trans(trans).set_ease(Tween.EASE_OUT)
