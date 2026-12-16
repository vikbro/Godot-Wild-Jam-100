extends VBoxContainer

@export var allBattles: Array[BattleInfo]
@export var battleListScene:PackedScene
@export var enemyScene:PackedScene

func _ready() -> void:
	for i in range(1):
		var info:BattleInfo = allBattles.pick_random();
		allBattles.erase(info)
		var option : battle_list_option= battleListScene.instantiate()
		self.add_child(option)
		option.pressed.connect(optionPicked)
		option.battleInfo = info;
		
		option.checkBox.text = info.name;

func optionPicked(option:battle_list_option):
	for enemy in option.battleInfo.enemies:
		var enemyObject : Enemy = enemyScene.instantiate()
		enemyObject.stats = enemy
		Events.enemySpawned.emit(enemyObject)
