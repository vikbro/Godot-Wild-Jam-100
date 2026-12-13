extends Node2D

var trackMouse:bool;
@export var wheelObject:Control
@export var wheelRadius:float

func _ready() -> void:
	var heal:Section = Heal.new();
	var dmg:Section = DamageSelf.new();
	var split:Section = Split.new();
	
	Wheel.instance.AddNewSection(dmg, 100, Color.BLUE)
	Wheel.instance.AddNewSection(split, 150, Color.GREEN)
	Wheel.instance.AddNewSection(heal, 150, Color.RED)
	Wheel.instance.AddNewSection(split, 150, Color.DARK_BLUE)


func _on_control_mouse_entered() -> void:
	trackMouse=true

func _on_control_mouse_exited() -> void:
	trackMouse = false

func _physics_process(delta: float) -> void:
	var mouse_position := get_global_mouse_position()
	
	var difference:Vector2 = mouse_position-wheelObject.position;
	
	if(difference.length()<wheelRadius):
		pass
	
