class_name Stats
extends Resource

signal stats_changed 
signal explode 

const MAX_BLOCK := 999
const MAX_BOMBS := 10

@export var max_health := 1
@export var art : Texture

var health : int : set = set_health
var block : int : set = set_block
var hardBlock:int
var bombStacks:int : set = set_bomb_stacks

func addBombStacks(value:int):
	bombStacks += value;

func set_bomb_stacks(value:int):
	if value >= MAX_BOMBS:
		explode.emit()
		return
	bombStacks = value
	stats_changed.emit()

func set_health(value: int) -> void:
	health = clampi(value,0,max_health)
	stats_changed.emit()
	pass


func set_block(value: int) -> void:
	block = clampi(value,0,MAX_BLOCK)
	stats_changed.emit()
	pass

func take_damage(damage : int) -> void:
	if damage <=0:
		return
	var initiral_damage = damage
	damage = clampi(damage - block,0,damage)
	self.block = clampi(block - initiral_damage, 0, block)
	self.health -= damage

func Direct_damage(damage:int):
	if damage <=0:
		return
	self.health -= damage

func heal(amount : int) -> void:
	self.health += amount
	pass

func create_instance() -> Resource:
	var instance: Stats = self.duplicate()
	instance.health = max_health
	instance.block = 0
	return instance
