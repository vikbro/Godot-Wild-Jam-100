extends Control

@export var change_every := 1.6        # seconds between new slice sizes
@export var tween_time := 1.1
@export_range(0.1, 5.0) var min_weight := 0.4
@export_range(0.1, 5.0) var max_weight := 2.0
@export var gap_degrees := 3.0  # empty wedge between slices

var _slices: Array[TextureProgressBar] = []
var _weights: Array[float] = []

func _ready() -> void:
	for child in get_children():
		if child is TextureProgressBar:
			_slices.append(child)
	for i in _slices.size():
		_weights.append(1.0)
	_apply()
	_next_shape()

func _next_shape() -> void:
	var from := _weights.duplicate()
	var to := []
	for i in _slices.size():
		to.append(randf_range(min_weight, max_weight))
	
	#Animation
	var tween := create_tween()
	tween.tween_method(_blend.bind(from, to), 0.0, 1.0, tween_time) \
		.set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	tween.tween_interval(change_every)
	tween.tween_callback(_next_shape)

func _blend(t: float, from: Array, to: Array) -> void:
	for i in _weights.size():
		_weights[i] = maxf(0.05, lerpf(from[i], to[i], t))
	_apply()

func _apply() -> void:
	var total := 0.0
	for w in _weights:
		total += w
	var start := 0.0
	for i in _slices.size():
		var degrees := _weights[i] / total * 360.0
		_slices[i].radial_initial_angle = start
		_slices[i].value = maxf(degrees - gap_degrees, 0.0)
		start += degrees
