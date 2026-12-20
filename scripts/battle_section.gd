extends VBoxContainer

@export var allBattles: Array[BattleInfo]
@export var battleListScene:PackedScene
@export var enemyScene:PackedScene

func start() -> void:
	for child in self.get_children():
		child.queue_free()
	
	for i in range(1):
		var info:BattleInfo = allBattles.pick_random();
		
		var option : battle_list_option= battleListScene.instantiate()
		self.add_child(option)
		option.pressed.connect(optionPicked)
		option.battleInfo = info;
		
		option.checkBox.text = info.name;

func optionPicked(option:battle_list_option):
	#tuk moga da kaja na marto edin trik s unique
	$"../../../../../..".close()
	Wheel.Unlock()
	
	for enemy in option.battleInfo.enemies:
		var enemyObject : Enemy = enemyScene.instantiate()
		enemyObject.stats = enemy.duplicate()
		Events.enemySpawned.emit(enemyObject)
