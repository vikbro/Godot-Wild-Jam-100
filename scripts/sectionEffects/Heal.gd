class_name Heal

extends Section

func GetName()->String:
	return "Heal"

func Selected(strength:int, target:Stats)->void:
	Wheel.instance.playerStats.Heal(strength)
