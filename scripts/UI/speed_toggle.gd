extends Button
@export var fast_speed := 2.0

@export var normal_text := "Speed x1"
@export var fast_text := "Speed x2"

func _ready() -> void:
	toggle_mode = true
	toggled.connect(_apply)
	_apply(button_pressed)

func _apply(on: bool) -> void:
	Engine.time_scale = fast_speed if on else 1.0
	text = fast_text if on else normal_text

func _exit_tree() -> void:
	# time_scale is global: put it back when leaving the scene.
	Engine.time_scale = 1.0
