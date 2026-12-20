class_name battle_list_option

extends CenterContainer

@export var checkBox:CheckBox
@export var battleInfo:BattleInfo

signal pressed(option:battle_list_option)

func _on_check_box_button_down() -> void:
	if not listOption.canEnterBattle:
		$CheckBox.button_pressed = false;
		return
	Wheel.Unlock()
	pressed.emit(self) # Replace with function body.
