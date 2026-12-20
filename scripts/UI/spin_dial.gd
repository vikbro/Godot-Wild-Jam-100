extends Range


@export var turns_for_full := 1.0
@export var key_step := 0.05
@export var audio_bus_name:String

var _dragging := false
var _last_angle := 0.0
var _last_tick := -1
var _shake_tween: Tween

@onready var _ring: TextureProgressBar = $Ring
@onready var _knob: Control = $Knob
@onready var _value_label: Label = $ValueLabel

func _ready() -> void:
	_ring.share(self)   # the ring now always shows this Range's value

	_last_tick = roundi(value * 20.0)
	_update_visuals()
	focus_entered.connect(_pop.bind(1.08))
	focus_exited.connect(_pop.bind(1.0))

func _pop(target: float) -> void:
	create_tween().tween_property(self, "scale", Vector2.ONE * target, 0.45) \
		.set_trans(Tween.TRANS_ELASTIC).set_ease(Tween.EASE_OUT)

func _on_value_changed(new_value: float) -> void:
	var index= AudioServer.get_bus_index(audio_bus_name)
	AudioServer.set_bus_volume_db(index, linear_to_db(new_value)*2 + 6)
	
	_update_visuals()
	var tick := roundi(new_value * 20.0)
	if tick != _last_tick:
		_last_tick = tick
		$"../../AudioStreamPlayer2".play()

func _update_visuals() -> void:
	_knob.rotation = ratio * TAU * turns_for_full
	_value_label.text = "%d%%" % roundi(ratio * 100.0)

func _gui_input(event: InputEvent) -> void:
	var mb := event as InputEventMouseButton
	var mm := event as InputEventMouseMotion
	if mb and mb.button_index == MOUSE_BUTTON_LEFT:
		_dragging = mb.pressed and _is_on_knob(mb.position)
		if _dragging:
			_last_angle = _angle_at(mb.position)
			grab_focus()
		accept_event()
	elif mb and mb.pressed and mb.button_index == MOUSE_BUTTON_WHEEL_UP:
		_nudge(key_step)
		accept_event()
	elif mb and mb.pressed and mb.button_index == MOUSE_BUTTON_WHEEL_DOWN:
		_nudge(-key_step)
		accept_event()
	elif mm and _dragging:
		var a := _angle_at(mm.position)
		var turned := wrapf(a - _last_angle, -PI, PI)   # + = clockwise
		_last_angle = a
		_nudge(turned / (TAU * turns_for_full) * (max_value - min_value))
		accept_event()
	elif event.is_action_pressed("ui_right", true):
		_nudge(key_step)
		accept_event()
	elif event.is_action_pressed("ui_left", true):
		_nudge(-key_step)
		accept_event()

func _nudge(amount: float) -> void:
	var at_limit := (amount > 0.0 and value >= max_value) or (amount < 0.0 and value <= min_value)
	if at_limit:
		_shake()
	else:
		value += amount

func _shake() -> void:
	if _shake_tween and _shake_tween.is_running():
		return
	
	$"../../AudioStreamPlayer3".play()
	var x := _knob.position.x
	_shake_tween = create_tween()
	for offset in [6.0, -6.0, 4.0, -4.0, 0.0]:
		_shake_tween.tween_property(_knob, "position:x", x + offset, 0.04)

func _knob_center() -> Vector2:
	return _knob.position + _knob.size * 0.5

func _is_on_knob(p: Vector2) -> bool:
	return p.distance_to(_knob_center()) <= _knob.size.x * 0.5

func _angle_at(p: Vector2) -> float:
	var v := p - _knob_center()
	return atan2(v.y, v.x)
