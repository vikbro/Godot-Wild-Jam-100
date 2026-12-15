class_name Section

extends Node

func GetName()->String:
	return "noSectionType"

func Selected(strength:int)->void:
	pass

func ChooseTarget() -> Enemy:
	var enemy:Enemy = await Events.enemy_clicked
	print(enemy)
	return enemy
