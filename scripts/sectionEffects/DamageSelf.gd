class_name DamageSelf

extends Section

var strength:int

func GetName()->String:
	return "Damage"

func Selected(strength:int, target:Stats)->void:
	Wheel.instance.playerStats.TakeDamage(strength)
