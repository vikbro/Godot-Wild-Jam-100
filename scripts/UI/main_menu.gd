extends Control

const GAME_SCENE := "res://scene/tutorial.tscn" # Here comes Wheel or whatever. ye
const OPTIONS_SCENE := "res://scene/UI/options_menu.tscn"

@export var hover_orbit_speed := 0.15  

var _speed_tween: Tween

@onready var _orbit_animation: AnimationPlayer = $Orbit/OrbitAnimation
@onready var _first_button: Button = $Orbit/Path/PlayFollow/PlayButton

func _unhandled_input(event: InputEvent) -> void:
	# Nothing focused and the player presses a direction: focus PLAY.
	var nav := event.is_action_pressed("ui_up") or event.is_action_pressed("ui_down") \
		or event.is_action_pressed("ui_left") or event.is_action_pressed("ui_right")
	if nav and get_viewport().gui_get_focus_owner() == null:
		_first_button.grab_focus()
		get_viewport().set_input_as_handled()

func _on_button_focus_entered() -> void:
	_set_orbit_speed(hover_orbit_speed)

func _on_button_focus_exited() -> void:
	_set_orbit_speed(1.0)

func _set_orbit_speed(target: float) -> void:
	if _speed_tween:
		_speed_tween.kill()
	_speed_tween = create_tween()
	_speed_tween.tween_property(_orbit_animation, "speed_scale", target, 0.5)

func _on_play_pressed() -> void:
	Player.instance.stats.heal(10000000)
	Transition.change_scene(GAME_SCENE)

func _on_options_pressed() -> void:
	Transition.change_scene(OPTIONS_SCENE)

func _on_quit_pressed() -> void:
	await get_tree().create_timer(0.5).timeout   # let the button finish its spin
	get_tree().quit()
