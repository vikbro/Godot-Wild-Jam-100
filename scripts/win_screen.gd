extends Control

const MENU_SCENE := "res://scene/UI/main_menu.tscn"# Here comes Wheel or whatever. ye

func _on_button_button_down() -> void:
	Transition.change_scene(MENU_SCENE)
