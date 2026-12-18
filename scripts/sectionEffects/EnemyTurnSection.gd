class_name EnemyTurnSection

extends Section

func GetName()->String:
	return "Enemy turn"
	
func GetTooltipText():
	return "ENEMIES ATTACK"

func Selected(strength:int)->void:
	Events.player_turn_ended.emit()
	pass
