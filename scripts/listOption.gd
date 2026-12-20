class_name listOption

extends CenterContainer

signal optionChosen(option:listOption)

@export var changeWeight:modyfyingMenu
@export var changeStrength:modyfyingMenu
@export var addSectionObject:Node2D
@export var checkBox:CheckBox
@export var sectionsPosition:Vector2

static var canEnterBattle:bool = true;

var active:bool=false

func setUp():
	pass

func chosen():
	pass

func reverse():
	pass

func Off():
	checkBox.disabled = true;
	checkBox.button_pressed = true
