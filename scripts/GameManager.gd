class_name GameManager

extends Node2D

@export var wheel:Wheel

func _ready() -> void:
	var section:Section = Section.new();
	wheel.AddNewSection(section, 100, Color.RED)
	wheel.AddNewSection(section, 50, Color.PINK)
	wheel.AddNewSection(section, 50, Color.GREEN)
	
	wheel.Spin()
