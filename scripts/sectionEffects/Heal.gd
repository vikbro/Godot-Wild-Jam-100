class_name Heal

extends Section

func GetTooltipText():
	return "heals you"

func GetName()->String:
	return "Heal"

func GetEffectText(strength:int)->String:
	return "Heal +%d" % strength

func Selected(strength:int)->void:
	Player.instance.stats.heal(strength)
