class_name Section

extends Node

var strength:int

func GetTooltipText():
	return "this is an effect"

func GetName()->String:
	return "noSectionType"

func Selected()->void:
	pass

## Lets the player click an enemy. Draws the target selector arc from the
## centre of the wheel to the mouse until an enemy is clicked.
func ChooseTarget() -> Enemy:
	Wheel.Lock()   # no new spin while aiming
	Events.target_aim_started.emit(Wheel.instance.center())
	var enemy:Enemy = await Events.enemy_clicked
	Events.target_aim_ended.emit(enemy)
	Wheel.Unlock()
	return enemy
