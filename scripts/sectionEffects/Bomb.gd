class_name Bomb

extends Section

func GetTooltipText():
	return "puts a bomb stack on an enemy.\n on 10 stacks the target explodes"
	
func GetName()->String:
	return "BOMB?"

func Selected(strength:int)->void:
	var enemy:Enemy = await ChooseTarget();
	enemy.stats.addBombStacks(strength);
	pass
