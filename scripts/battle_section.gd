extends VBoxContainer

@export var allBattles: Array[BattleInfo]

func _ready() -> void:
	for i in range(2):
		var info:BattleInfo = allBattles.pick_random();
		allBattles.erase(info)
