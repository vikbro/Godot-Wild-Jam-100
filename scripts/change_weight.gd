class_name modyfyingMenu

extends Node2D

var trackMouse:bool;
@export var wheelRadius:float
@export var wheelModifier:WheelModifier
@export var shouldWork:bool
var angle:float

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("mouse_click") && isGlowing:
		wheelModifier.SectionChosen(Wheel.instance.GetSectionByAngle(angle +PI))
		shouldWork = false
		isGlowing = false
		listOption.canEnterBattle = true;
		Wheel.instance.z_index = 0
		Wheel.instance.StopHighlighting()

func _on_control_mouse_entered() -> void:
	trackMouse=true

func _on_control_mouse_exited() -> void:
	trackMouse = false

var isGlowing:bool = false;

func _physics_process(delta: float) -> void:
	if shouldWork:
		var mouse_position := get_local_mouse_position()
		
		var difference:Vector2 = mouse_position-Wheel.instance.center().global_position;
		
		if(difference.length()<wheelRadius):
			if not isGlowing:
				isGlowing = true
				Wheel.instance.StartHighlighting()
			
			angle = difference.angle();
			Wheel.instance.SetHighlightingAngle(angle +PI)
		elif isGlowing:
			Wheel.instance.StopHighlighting()
			isGlowing = false
