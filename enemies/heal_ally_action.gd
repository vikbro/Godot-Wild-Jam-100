extends EnemyAction

@export var heal_amount := 4
@export var ally_name := "CEO"

func perform_action() -> void:
	var who := _find_ally()
	if who:
		who.stats.heal(heal_amount)
		_glow(who)
	finish(0.6)

func _find_ally() -> Enemy:
#	Could fic to be in another droup?
	for node in get_tree().get_nodes_in_group("enemies"):
		var other := node as Enemy
		if other and other != enemy and not other._dying and other.stats.enemy_name == ally_name:
			return other
	return enemy

func _glow(who: Enemy) -> void:
	# Quick green glow on the healed enemy (overbright modulate, like the hit flash).
	who.canvas_group.modulate = Color(0.6, 2.0, 0.7)
	who.create_tween().tween_property(who.canvas_group, "modulate", Color.WHITE, 0.4)
