class_name Heal

extends Section

func GetTooltipText():
	return "heals you"

func GetName()->String:
	return "Heal"

func Selected()->void:
	Player.instance.stats.heal(strength)
