class_name EnemyTurnSection

extends Section

func GetName()->String:
	return "Enemy turn"
	
func GetTooltipText():
	return "ENEMIES ATTACK"

func Selected()->bool:
	Events.player_turn_ended.emit()
	finished.emit()
	return true
