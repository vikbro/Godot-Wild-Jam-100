extends Node2D
class_name EnemyHandler

@export var enemyPositions:Array[Node2D]

func _ready() -> void:
	Events.player_turn_ended.connect(start_turn)
	Events.enemy_action_complete.connect(_on_enemy_action_complete)
	Events.enemySpawned.connect(AddEnemy)

func reset_enemy_actions() -> void:
	var enemy: Enemy
	for child in get_children():
		enemy = child as Enemy
		enemy.current_action = null
		enemy.update_action()
	pass

func start_turn() -> void:
	if get_child_count() == 0:
		Events.enemy_turn_ended.emit()   # nothing to do: hand the turn straight back
		return
	
	Wheel.Lock()   # no spinning while the enemies act
	var first_enemy: Enemy = get_child(0) as Enemy
	first_enemy.do_turn()

func _on_enemy_action_complete(enemy: Enemy) -> void:
	if enemy.get_index() == get_child_count() - 1:
		reset_enemy_actions()   # pick (and show) each enemy's next move
		Wheel.Unlock()
		Events.enemy_turn_ended.emit()
		return
	
	var next_enemy: Enemy = get_child(enemy.get_index()+1) as Enemy
	next_enemy.do_turn()
	pass

func AddEnemy(enemy:Enemy):
	self.add_child(enemy)
	enemy.global_position = enemyPositions[get_children().size() - 1].global_position
	
	enemy.scale = Vector2(0.6,0.6);

func _on_child_exiting_tree(node: Node) -> void:
	if self.get_children().size() == 1:
		$"../TodoList".open();
