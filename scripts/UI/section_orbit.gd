extends Node2D
## Orbit for the Add Section choices, like the main menu.
## The OrbitAnimation (AnimationPlayer) moves the three PathFollow2Ds around
## Path (edit the curve / speed in the editor). This script only adds feel:
## while the mouse is over a choice, the orbit slows down and that choice grows.

## Orbit speed while a choice is hovered (1 = normal).
@export var hover_speed := 0.12
## How much a hovered choice grows.
@export var hover_grow := 1.15

var _displays: Array[section_display] = []
var _rest_scale := {}          # display -> its normal scale
var _was_hovered := {}         # display -> hovered last frame

@onready var _animation: AnimationPlayer = $OrbitAnimation


func _ready() -> void:
	for follow in $Path.get_children():
		for child in follow.get_children():
			var display := child as section_display
			if display:
				_displays.append(display)
				_rest_scale[display] = display.scale
				_was_hovered[display] = false


func _process(delta: float) -> void:
	var any_hovered := false
	for display in _displays:
		var hovered := display.visible and display.hovering
		any_hovered = any_hovered or hovered
		if hovered != _was_hovered[display]:
			_was_hovered[display] = hovered
			var target: Vector2 = _rest_scale[display] * (hover_grow if hovered else 1.0)
			display.create_tween().tween_property(display, "scale", target, 0.3) \
				.set_trans(Tween.TRANS_ELASTIC).set_ease(Tween.EASE_OUT)

	# Ease the orbit speed towards normal or slow.
	var target_speed := hover_speed if any_hovered else 1.0
	_animation.speed_scale = lerpf(_animation.speed_scale, target_speed, 1.0 - exp(-delta * 6.0))
