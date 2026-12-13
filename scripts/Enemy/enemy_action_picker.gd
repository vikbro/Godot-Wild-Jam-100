extends Node
class_name EnemyActionPicker

@export var enemy: Enemy: set = _set_enemy
#Default player, however could make i target enemy 
@export var target: Node2D: set = _set_target

@onready var total_weight := 0.0

func _ready() -> void:
	target = get_tree().get_first_node_in_group("player")
	setup_chance()


func get_action() -> EnemyAction:
#	Conditional actions always have priority over chance based
	var action := get_first_conditional_action()
	if action:
		return action
	
	return get_chance_based_action()
	pass

func peek_first_conditional_action() -> EnemyAction:
	var action: EnemyAction
	
	for child in get_children():
		action = child as EnemyAction
		if not action or action.type != EnemyAction.Type.CONDITIONAL:
			continue
		
		if action.is_performable():
			return action
		
	return null

func get_first_conditional_action() -> EnemyAction:
	var action: EnemyAction
	
	for child in get_children():
		action = child as EnemyAction
		if not action or action.type != EnemyAction.Type.CONDITIONAL:
			continue
		
		if action.is_performable():
			return action
		
	return null
	

func get_chance_based_action() -> EnemyAction:
	var action: EnemyAction
	var roll := randf_range(0.0, total_weight)
	
	for child in get_children():
		action = child as EnemyAction
		if not action or action.type != EnemyAction.Type.CHANCE_BASED:
			continue
		if action.accumulated_weight > roll:
			return action
	return null


func setup_chance() -> void:
	var action: EnemyAction
	for child in get_children():
		action = child as EnemyAction
		if not action or action.type != EnemyAction.Type.CHANCE_BASED:
			continue
	
		total_weight += action.chance_weight
		action.accumulated_weight = total_weight
		
	pass

func _set_enemy(value: Enemy) -> void:
	enemy = value

#	Sets the target enemy to all actions (like Card UI)
	print(enemy)
	for action in get_children():
		print(action)
		action.enemy = enemy
		
	pass

func _set_target(value : Node2D) -> void:
	target = value
	
#	Sets the target player to all actions
	for action in get_children():
		action.target = target
		
	pass

func peek_next_action() -> EnemyAction:
#	Conditional actions always have priority over chance based
	var action := peek_first_conditional_action()
	if action:
		return action
	
	return get_chance_based_action()
	pass
