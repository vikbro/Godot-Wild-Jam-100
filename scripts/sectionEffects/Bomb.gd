class_name Bomb

extends Section

func GetTooltipText():
	return "puts a bomb stack on an enemy.\n on 10 stacks the target explodes"
	
func GetName()->String:
	return "bomb " + str(strength)

func Selected()->bool:
	var enemy:Enemy = await ChooseTarget();
	enemy.stats.addBombStacks(strength/10);
	finished.emit()
	return true
