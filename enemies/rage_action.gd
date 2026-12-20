extends EnemyAction

@export var damage := 5
## seconds between targets.
@export var hop_time := 0.3
## Pause on each target after the hit.
@export var hit_pause := 0.15
@export var strike_distance := 90.0

func perform_action() -> void:
	if not enemy or not target:
		finish()
		return

	var start := enemy.global_position

	var victims: Array[Node2D] = [target]
	for other in get_tree().get_nodes_in_group("enemies"):
		if other != enemy:
			victims.append(other)

	var tween := create_tween().set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_IN_OUT)
	for victim in victims:
		tween.tween_property(enemy, "global_position", _strike_spot(victim, start), hop_time)
		tween.tween_callback(_hit.bind(victim))
		tween.tween_interval(hit_pause)
	tween.tween_property(enemy, "global_position", start, hop_time)
	#tween.tween_callback(_hit_self)

func _strike_spot(victim: Node2D, from: Vector2) -> Vector2:
	if victim == target:
		return victim.global_position + Vector2.RIGHT * 32
	var away := from - victim.global_position
	if away.length() < 1.0:
		away = Vector2.RIGHT
	return victim.global_position + away.normalized() * strike_distance

func _hit(victim) -> void:
	if not is_instance_valid(victim):
		return
	if victim is Enemy and victim._dying:
		return
	_damage(victim)

#func _hit_self() -> void:
#	_damage(enemy)
#
#	finish(0.6)

func _damage(who: Node) -> void:
	var effect := DamageEffect.new()
	effect.amount = damage
	effect.execute([who])
