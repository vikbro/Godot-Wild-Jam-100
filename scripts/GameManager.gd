class_name GameManager

extends Node2D

@export var wheel:Wheel

@onready var spin_button: Button = $Button

func _ready() -> void:
	Events.player_turn_ended.connect(_on_enemy_turn_started)
	Events.enemy_turn_ended.connect(_on_enemy_turn_ended)

	Wheel.instance.position = Vector2(-500,20)
	
	var heal:Section = Heal.new();
	#var enemyTurn:Section = EnemyTurnSection.new();
	var dmgAll:Section = TurnHPIntoBlock.new();
	var popularity:Section = Popularity.new();
	
	#Player.instance.add_child(dmgAll)
	#Player.instance.add_child(heal)
	#Player.instance.add_child(popularity)
	#Player.instance.add_child(enemyTurn)
	
	Wheel.instance.AddNewSection(dmgAll, 20, Color.BLUE, 5)
	Wheel.instance.AddNewSection(heal, 20, Color.RED)
	Wheel.instance.AddNewSection(popularity, 10, Color.RED)
	#Wheel.instance.AddNewSection(enemyTurn, 140, Color.RED)


func _on_button_pressed() -> void:
	Wheel.instance.Spin()
	pass # Replace with function body.


func _on_enemy_turn_started() -> void:
	spin_button.disabled = true


func _on_enemy_turn_ended() -> void:
	spin_button.disabled = false
