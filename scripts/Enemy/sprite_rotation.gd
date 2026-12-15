extends Node

@onready var character_art: Sprite2D = $"../CanvasGroup/CharacterArt"
@onready var silhoutte_outline: Sprite2D = $"../CanvasGroup/SilhoutteOutline"
@onready var silhoutte: Sprite2D = $"../CanvasGroup/Silhoutte"

@onready var canvas_group: CanvasGroup = $"../CanvasGroup"

## Seconds for one full turn.
@export var seconds_per_turn := 2.0:
	set(value):
		seconds_per_turn = maxf(value, 0.01)
		_restart()

## Speed multiplier: 1 = normal, 2 = twice as fast, 0 = stopped.
@export var speed := 1.0:
	set(value):
		speed = maxf(value, 0.0)
		if _tween:
			_tween.set_speed_scale(speed)   # changes speed without restarting

@export var clockwise := true:
	set(value):
		clockwise = value
		_restart()

var _tween: Tween


func _ready() -> void:
	_restart()


func _restart() -> void:
	if not is_inside_tree():
		return
	if _tween:
		_tween.kill()
	# Start from the current angle so a restart doesn't jump.
	rotation = wrapf(rotation, 0.0, TAU)
	var turn := TAU if clockwise else -TAU
	_tween = create_tween().set_loops()   # no number = loop forever
	_tween.set_speed_scale(speed)
	_tween.tween_property(self, "rotation", rotation + turn, seconds_per_turn) \
		.from(rotation)
