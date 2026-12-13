class_name DamageSelf

extends Section

var strength:int

func GetName()->String:
	return "Damage"

func Selected(strength:int)->void:
	Player.instance.stats.take_damage(strength)
	pass
