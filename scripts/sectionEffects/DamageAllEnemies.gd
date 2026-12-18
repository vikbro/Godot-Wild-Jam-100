class_name DamageAllEnemies

extends Section

func GetTooltipText():
	return "deals damage to all enemies"
	
func GetName()->String:
	return "Slash"

func Selected(strength:int)->void:
	var enemies = get_tree().get_nodes_in_group("enemies")
	for enemy : Enemy in enemies:
		enemy.take_damage(strength)
