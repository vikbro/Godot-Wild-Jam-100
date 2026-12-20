class_name DealDamage

extends Section

func GetName()->String:
	return "deal " + str(strength) + " damage"
	
func GetTooltipText():
	return "deals 5 damage"

func Selected()->bool:
	var enemy:Enemy = await ChooseTarget();
	enemy.take_damage(strength);
	finished.emit()
	return true
