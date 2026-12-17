class_name GameManager

extends Node2D

@export var wheel:Wheel

func _ready() -> void:
	Wheel.instance.position = Vector2(-500,20)
	
	var heal:Section = Heal.new();
	
	var dmgAll:Section = DealDamage.new();
	var split:Section = Split.new();
	
	Player.instance.add_child(dmgAll)
	Player.instance.add_child(heal)
	
	Wheel.instance.AddNewSection(dmgAll, 10, Color.BLUE)
	Wheel.instance.AddNewSection(heal, 1, Color.RED)
	Wheel.instance.AddNewSection(split, 1, Color.PURPLE)
	
	Wheel.instance.Spin()


func _on_button_pressed() -> void:
	Wheel.instance.Spin()
	pass # Replace with function body.
