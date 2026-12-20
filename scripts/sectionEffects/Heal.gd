class_name Heal

extends Section

func GetTooltipText():
	return "heals you"

func GetName()->String:
	return "Heal for: " + str(strength*3)

func GetEffectText(strength:int)->String:
	return "Heal + %d" % (strength*3)

func Selected()->bool:
	Player.instance.stats.heal(strength*3)
	finished.emit()
	return true
