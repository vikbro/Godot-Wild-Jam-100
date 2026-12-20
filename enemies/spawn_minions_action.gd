extends EnemyAction

@export var minion_stats: EnemyStats
@export var minion_scene: PackedScene
@export var count := 2

@export_range(0.0, 1.0) var health_threshold := 0.5

var _used := false

func is_performable() -> bool:
	if not enemy or _used:
		return false
	return enemy.stats.health <= enemy.stats.max_health * health_threshold

func perform_action() -> void:
	_used = true
	if minion_stats and minion_scene:
		for i in count:
			var minion: Enemy = minion_scene.instantiate()
			minion.stats = minion_stats.duplicate()
			Events.enemySpawned.emit(minion)
	finish(0.8)
