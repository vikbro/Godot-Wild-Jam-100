class_name GameManager

extends Node2D

@export var wheel:Wheel

func _ready() -> void:
	Wheel.instance.position = Vector2(-500,20)
	
	var heal:Section = Heal.new();
	
	var dmgAll:Section = DealDamage.new();
	
	Player.instance.add_child(dmgAll)
	
	Wheel.instance.AddNewSection(dmgAll, 1, Color.BLUE)
	
	Wheel.instance.Spin()


func _on_button_pressed() -> void:
	Wheel.instance.Spin()
	pass # Replace with function body.
