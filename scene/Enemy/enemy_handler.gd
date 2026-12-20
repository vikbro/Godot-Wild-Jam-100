extends Node2D
class_name EnemyHandler

@export var enemyPositions:Array[Node2D]
@export var turn_start_delay := 2

## Enemies still to act this turn. Built when the turn starts, so enemies that
## die mid-turn are skipped and enemies spawned mid-turn act next turn.
var _turn_queue: Array = []
var _in_turn := false

static var instance:EnemyHandler

func _ready() -> void:
	Events.player_turn_ended.connect(start_turn)
	Events.enemy_action_complete.connect(_on_enemy_action_complete)
	Events.enemySpawned.connect(AddEnemy)
	instance = self

func reset_enemy_actions() -> void:
	for child in get_children():
		var enemy := child as Enemy
		if not enemy or enemy._dying:
			continue
		enemy.current_action = null
		enemy.update_action()

func start_turn() -> void:
	
	
	_turn_queue.clear()
	for child in get_children():
		var enemy := child as Enemy
		if enemy and not enemy._dying:
			_turn_queue.append(enemy)
	
	if _turn_queue.is_empty():
		Events.enemy_turn_ended.emit()   # nothing to do: hand the turn straight back
		return
	
	_in_turn = true
	Wheel.Lock()   # no spinning while the enemies act (or during the pause)
	
	Events.player_effect_played.emit("Enemy turn", Color(1, 0.36, 0.32))
	
	if turn_start_delay > 0.0:
		await get_tree().create_timer(turn_start_delay, false).timeout
	_next_enemy()

## The argument may be a freed enemy (one that died during its own move),
## so it is untyped and not used: the queue decides who goes next.
func _on_enemy_action_complete(_enemy = null) -> void:
	if _in_turn:
		_next_enemy()

func _next_enemy() -> void:
	while not _turn_queue.is_empty():
		var enemy = _turn_queue.pop_front()
		if is_instance_valid(enemy) and not enemy._dying:
			enemy.do_turn()
			return
	_end_turn()

func _end_turn() -> void:
	_in_turn = false
	reset_enemy_actions()   # pick (and show) each enemy's next move
	Wheel.Unlock()
	Events.enemy_turn_ended.emit()

## Puts a new enemy into the first free spot. If every spot is taken, the
## enemy is dropped (e.g. extra stockholders when the field is full).
func AddEnemy(enemy:Enemy):
	var spot := _free_spot()
	if spot == null:
		push_warning("EnemyHandler: no free spot, skipped " + str(enemy.stats.enemy_name if enemy.stats else enemy))
		enemy.queue_free()
		return
	self.add_child(enemy)
	enemy.global_position = spot.global_position
	# Pop in.
	enemy.scale = Vector2.ZERO
	create_tween().tween_property(enemy, "scale", Vector2(0.6, 0.6), 0.4) \
		.set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)

func _free_spot() -> Node2D:
	for spot in enemyPositions:
		var taken := false
		for child in get_children():
			var enemy := child as Enemy
			if enemy and not enemy._dying \
					and enemy.global_position.distance_to(spot.global_position) < 10.0:
				taken = true
				break
		if not taken:
			return spot
	return null

func _on_child_exiting_tree(node: Node) -> void:
	if self.get_children().size() == 1:
		$"../TodoList".open();
		$"../Button".disabled = false

func getEnemies() -> Array[Enemy]:
	return self.get_children() as Array[Enemy]
