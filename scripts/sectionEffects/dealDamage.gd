class_name DealDamage

extends Section

func GetName()->String:
	return "DMG"
	
func GetTooltipText():
	return "deals some? damage"

func Selected(strength:int)->void:
	var enemy:Enemy = await ChooseTarget();
	enemy.take_damage(strength);
	pass
