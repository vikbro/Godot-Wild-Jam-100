extends EnemyAction

@export var damage := 6

func perform_action() -> void:
	if not enemy or not target:
		finish()
		return
		
	var start := enemy.global_position
	var end := target.global_position + Vector2.RIGHT * 32
	var tween := create_tween().set_trans(Tween.TRANS_QUINT)
	tween.tween_property(enemy, "global_position", end, 0.4)
	tween.tween_callback(_hit)
	tween.tween_interval(0.25)
	tween.tween_property(enemy, "global_position", start, 0.4)
	tween.finished.connect(finish)

func _hit() -> void:
	var effect := DamageEffect.new()
	effect.amount = damage
	effect.execute([target])
