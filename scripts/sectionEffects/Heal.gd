class_name Heal

extends Section

func GetName()->String:
	return "Heal"

func Selected(strength:int)->void:
	Player.instance.stats.heal(strength)
