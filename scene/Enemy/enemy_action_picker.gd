extends Node
class_name EnemyActionPicker

@export var enemy: Enemy: set = _set_enemy
#Default player, however could make i target enemy 
@export var target: Node2D: set = _set_target


func _set_enemy(value: Enemy) -> void:
	pass

func _set_target(value : Node2D) -> void:
	pass
