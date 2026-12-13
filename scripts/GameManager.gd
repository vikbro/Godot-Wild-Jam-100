class_name GameManager

extends Node2D

@export var wheel:Wheel

func _ready() -> void:
	Wheel.instance.position = Vector2(-500,20)
	
	var heal:Section = Heal.new();
	var dmg:Section = DamageSelf.new();
	var split:Section = Split.new();
	
	Wheel.instance.AddNewSection(dmg, 100, Color.BLUE)
	Wheel.instance.AddNewSection(split, 150, Color.RED)
	Wheel.instance.AddNewSection(heal, 150, Color.GREEN)
	Wheel.instance.AddNewSection(split, 150, Color.PURPLE)
	
	Wheel.instance.Spin()


func _on_button_pressed() -> void:
	Wheel.instance.Spin()
	pass # Replace with function body.
