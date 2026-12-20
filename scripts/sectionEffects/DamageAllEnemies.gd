class_name DamageAllEnemies

extends Section

func GetTooltipText():
	return "deals damage to all enemies"
	
func GetName()->String:
	return "Slash" + str(strength)

func Selected()->bool:
	var enemies = EnemyHandler.instance.getEnemies()
	for enemy : Enemy in enemies:
		enemy.take_damage(strength)
	
	finished.emit()
	return true
