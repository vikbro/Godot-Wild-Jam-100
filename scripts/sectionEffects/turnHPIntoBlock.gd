class_name TurnHPIntoBlock

extends Section

func GetName()->String:
	return "swap " + str(strength)
	
func GetTooltipText():
	return "deals 10 damage and gives the enemy 5 block next turn"

func Selected()->bool:
	var enemy:Enemy = await ChooseTarget();
	enemy.Direct_damage(strength);
	
	enemy.stats.hardBlock+= strength/2
	enemy.update_stats()
	
	finished.emit()
	return true
