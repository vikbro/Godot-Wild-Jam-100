extends CanvasLayer

@onready var _popup: Control = $Popup
@onready var _label: Label = $Popup/Label
@onready var _animation: AnimationPlayer = $AnimationPlayer


func _ready() -> void:
	_popup.modulate.a = 0.0   # hidden until the first effect
	Events.player_effect_played.connect(show_effect)


func show_effect(text: String, color: Color = Color.WHITE) -> void:
	_label.text = text
	_label.add_theme_color_override("font_color", color)
	_animation.stop()          # restart if a pop-up is still showing
	_animation.play("pop")
