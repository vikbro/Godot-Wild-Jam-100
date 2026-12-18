class_name DamageSelf

extends Section

func GetTooltipText():
	return "SUICIDE!!!!!!!!!!!!!"
	
func GetName()->String:
	return "Damage"

func Selected(strength:int)->void:
	Player.instance.stats.take_damage(strength)
	pass
