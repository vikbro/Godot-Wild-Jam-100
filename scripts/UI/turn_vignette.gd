extends CanvasLayer

@export var player_color := Color(0.25, 0.55, 1.0, 0.4)
@export var enemy_color := Color(1.0, 0.2, 0.2, 0.5)
@export var fade_time := 0.5

var _tween: Tween

@onready var _vignette: TextureRect = $Vignette

func _ready() -> void:
	_vignette.modulate = player_color   # the game starts on the player's turn
	Events.player_turn_ended.connect(_fade_to.bind(enemy_color))
	Events.enemy_turn_ended.connect(_fade_to.bind(player_color))

func _fade_to(color: Color) -> void:
	if _tween:
		_tween.kill()
	_tween = create_tween()
	_tween.tween_property(_vignette, "modulate", color, fade_time) \
		.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
