class_name DamageSelf

extends Section

func GetTooltipText():
	return "SUICIDE!!!!!!!!!!!!!"
	
func GetName()->String:
	return "Damage Player"

func Selected()->bool:
	Player.instance.stats.take_damage(strength)
	return true
