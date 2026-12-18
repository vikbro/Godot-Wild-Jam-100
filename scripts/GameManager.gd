class_name GameManager

extends Node2D

@export var wheel:Wheel

func _ready() -> void:
	Wheel.instance.position = Vector2(-500,20)
	
	var heal:Section = Heal.new();
	var enemyTurn:Section = EnemyTurnSection.new();
	var dmgAll:Section = DealDamage.new();
	var popularity:Section = Popularity.new();
	
	Player.instance.add_child(dmgAll)
	Player.instance.add_child(heal)
	Player.instance.add_child(popularity)
	Player.instance.add_child(enemyTurn)
	
	Wheel.instance.AddNewSection(dmgAll, 100, Color.BLUE, 10)
	Wheel.instance.AddNewSection(heal, 50, Color.RED)
	Wheel.instance.AddNewSection(popularity, 20, Color.RED)
	Wheel.instance.AddNewSection(enemyTurn, 100, Color.RED)


func _on_button_pressed() -> void:
	Wheel.instance.Spin()
	pass # Replace with function body.
