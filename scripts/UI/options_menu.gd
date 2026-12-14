extends Control

const MAIN_MENU := "res://scene/UI/main_menu.tscn"

@onready var _first_dial: Control = $Dials/MasterDial


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		_on_back_pressed()
		get_viewport().set_input_as_handled()
		return
	var nav := event.is_action_pressed("ui_up") or event.is_action_pressed("ui_down") \
		or event.is_action_pressed("ui_left") or event.is_action_pressed("ui_right")
	if nav and get_viewport().gui_get_focus_owner() == null:
		_first_dial.grab_focus()
		get_viewport().set_input_as_handled()


func _on_back_pressed() -> void:
#	Save settings
	Transition.change_scene(MAIN_MENU)
