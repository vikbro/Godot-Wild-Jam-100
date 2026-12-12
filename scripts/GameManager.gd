class_name GameManager

extends Node2D

@export var wheel:Wheel

func _ready() -> void:
	var heal:Section = Heal.new();
	var dmg:Section = DamageSelf.new();
	
	wheel.AddNewSection(heal, 100, Color.RED)
	wheel.AddNewSection(dmg, 100, Color.BLUE)
	
	wheel.Spin()


func _on_button_pressed() -> void:
	wheel.Spin()
	pass # Replace with function body.
