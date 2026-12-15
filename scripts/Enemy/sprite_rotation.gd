extends Node

@export_group("Spin")
@export var target: Node2D:
	set(value):
		target = value
		_restart()

@export var seconds_per_turn := 2.0:
	set(value):
		seconds_per_turn = maxf(value, 0.01)
		_restart()

@export var speed := 1.0:
	set(value):
		speed = maxf(value, 0.0)
		if _tween:
			_tween.set_speed_scale(speed)  

@export var clockwise := true:
	set(value):
		clockwise = value
		_restart()

@export_group("Hover")
@export var hover_target: Node2D:
	set(value):
		hover_target = value
		_restart_hover()

@export var hover_height := 12.0:
	set(value):
		hover_height = value
		_restart_hover()

@export var hover_time := 2.4:
	set(value):
		hover_time = maxf(value, 0.05)
		_restart_hover()

@export var hover_tilt_degrees := 3.0:
	set(value):
		hover_tilt_degrees = value
		_restart_hover()

var _tween: Tween
var _hover_tween: Tween
var _hover_rest := Vector2.ZERO
var _hover_rest_saved := false

func _ready() -> void:
	_restart()
	_restart_hover()

func _restart() -> void:
	if not is_inside_tree() or not target:
		return
	if _tween:
		_tween.kill()
	target.rotation = wrapf(target.rotation, 0.0, TAU)
	var turn := TAU if clockwise else -TAU
	_tween = create_tween().set_loops()   # no number = loop forever
	_tween.set_speed_scale(speed)
	_tween.tween_property(target, "rotation", target.rotation + turn, seconds_per_turn) \
		.from(target.rotation)

func _restart_hover() -> void:
	if not is_inside_tree() or not hover_target:
		return
	if _hover_tween:
		_hover_tween.kill()
	if not _hover_rest_saved:
		_hover_rest = hover_target.position
		_hover_rest_saved = true
	hover_target.position = _hover_rest
	hover_target.rotation = 0.0

	var half := hover_time * 0.5
	var tilt := deg_to_rad(hover_tilt_degrees)
	var up := _hover_rest.y - hover_height
	var down := _hover_rest.y + hover_height

	_hover_tween = create_tween().set_loops()
	_hover_tween.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	_hover_tween.tween_property(hover_target, "position:y", up, half * 0.5).set_ease(Tween.EASE_OUT)
	_hover_tween.parallel().tween_property(hover_target, "rotation", -tilt, half * 0.5).set_ease(Tween.EASE_OUT)
	_hover_tween.tween_property(hover_target, "position:y", down, half)
	_hover_tween.parallel().tween_property(hover_target, "rotation", tilt, half)
	_hover_tween.tween_property(hover_target, "position:y", _hover_rest.y, half * 0.5).set_ease(Tween.EASE_IN)
	_hover_tween.parallel().tween_property(hover_target, "rotation", 0.0, half * 0.5).set_ease(Tween.EASE_IN)
