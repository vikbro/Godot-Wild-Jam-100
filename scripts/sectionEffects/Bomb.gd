class_name Bomb

extends Section

func GetName()->String:
	return "BOMB?"

func Selected(strength:int)->void:
	Player.instance.stats.addBombStacks(strength)
	pass
