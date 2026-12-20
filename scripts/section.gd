class_name Section

extends Node

signal finished;

var strength:int

func GetTooltipText():
	return "this is an effect"

func GetName()->String:
	return "noSectionType"

func Selected()->bool:
	return true

func GetEffectText(strength:int)->String:
	return GetName()

func ChooseTarget() -> Enemy:
	Wheel.Lock()   # no new spin while aiming
	Events.target_aim_started.emit(Wheel.instance.center())
	var enemy:Enemy = await Events.enemy_clicked
	Events.target_aim_ended.emit(enemy)
	Wheel.Unlock()
	return enemy
