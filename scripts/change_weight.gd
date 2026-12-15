class_name modyfyingMenu

extends Node2D

var trackMouse:bool;
@export var wheelPosition:Node2D
@export var wheelRadius:float
@export var wheelModifier:WheelModifier
@export var shouldWork:bool
var angle:float

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("mouse_click") && isGlowing:
		wheelModifier.SectionChosen(Wheel.instance.GetSectionByAngle(angle +PI))

func _ready() -> void:
	var heal:Section = Heal.new();
	var dmg:Section = DamageSelf.new();
	var split:Section = Split.new();
	
	Wheel.instance.AddNewSection(dmg, 100, Color.BLUE)
	Wheel.instance.AddNewSection(split, 150, Color.GREEN)
	Wheel.instance.AddNewSection(heal, 150, Color.RED)

func _on_control_mouse_entered() -> void:
	trackMouse=true

func _on_control_mouse_exited() -> void:
	trackMouse = false

var isGlowing:bool = false;

func _physics_process(delta: float) -> void:
	if trackMouse and shouldWork:
		var mouse_position := get_local_mouse_position()
		
		var difference:Vector2 = mouse_position-wheelPosition.position;
		
		if(difference.length()<wheelRadius):
			if not isGlowing:
				isGlowing = true
				Wheel.instance.StartHighlighting()
			
			angle = difference.angle();
			Wheel.instance.SetHighlightingAngle(angle +PI)
		elif isGlowing:
			Wheel.instance.StopHighlighting()
			isGlowing = false
