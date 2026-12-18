extends Control

var tween:Tween
const MENU_SCENE := "res://scene/UI/main_menu.tscn"

func startMenu(won: bool):
	$Control/CenterContainer/TextureRect2.pivot_offset = $Control/CenterContainer/TextureRect2.size * 0.5
	
	tween = get_tree().create_tween()
	tween.tween_property(self, "global_position", Vector2(0,0), 0.5)
	
	if won:
		tween.tween_property($Control/CenterContainer/TextureRect2, "rotation_degrees",1800 , 1)
		tween.set_trans(Tween.TRANS_ELASTIC)
	else:
		tween.tween_property($Control/CenterContainer/TextureRect2, "rotation_degrees",1980 , 1)
		tween.set_trans(Tween.TRANS_ELASTIC)

func _on_button_button_down() -> void:
	Transition.change_scene(MENU_SCENE)
	Player.instance.allSections = []
