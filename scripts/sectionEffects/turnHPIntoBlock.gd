class_name TurnHPIntoBlock

extends Section

func GetName()->String:
	return "swap " + str(strength)
	
func GetTooltipText():
	return "deals 5 damage and gives the enemy 5 block"

func Selected()->void:
	var enemy:Enemy = await ChooseTarget();
	enemy.take_damage(strength);
	enemy.stats.block+= strength
	pass
