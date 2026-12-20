extends EnemyAction

@export var damage := 5

func perform_action() -> void:
	if not enemy or not target:
		finish()
		return
	var start := enemy.global_position
	var end := target.global_position + Vector2.RIGHT * 32
	var tween := create_tween().set_trans(Tween.TRANS_QUINT)
	tween.tween_property(enemy, "global_position", end, 0.4)
	tween.tween_callback(_slash)
	tween.tween_interval(0.25)
	tween.tween_property(enemy, "global_position", start, 0.4)

func _slash() -> void:
	var targets: Array[Node] = [target]
	for other in get_tree().get_nodes_in_group("enemies"):
		targets.append(other)   # includes this enemy
	var effect := DamageEffect.new()
	effect.amount = damage
	effect.execute(targets)

	finish(0.7)
