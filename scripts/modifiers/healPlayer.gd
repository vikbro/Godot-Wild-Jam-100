class_name healPlayer

extends listOption

const HEAL_AMOUNT:int = 20

func _on_check_box_button_down() -> void:
	Player.instance.stats.heal(HEAL_AMOUNT);
