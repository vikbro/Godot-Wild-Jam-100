class_name Heal

extends Section

func GetTooltipText():
	return "heals you"

func GetName()->String:
	return "Heal"

func Selected(strength:int)->void:
	Player.instance.stats.heal(strength)
