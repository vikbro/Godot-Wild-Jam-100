class_name battle_list_option

extends CenterContainer

@export var checkBox:CheckBox
@export var battleInfo:BattleInfo

signal pressed(option:battle_list_option)

func _on_check_box_button_down() -> void:
	pressed.emit(self) # Replace with function body.
