extends VBoxContainer

var allAvaliableOptions:Array[listOption] = [
	ChooseNewSection.new(),
	BoostSection.new(),
	BoostStrength.new(),
	HealPlayerOption.new(),
]
@export var numberOfOption:int
@export var disabledCross:Texture2D

var allOptions:Array[listOption] = []

func Lock(choice:listOption):
	for option in allOptions:
		option.Off()

func start() -> void:
	for child in self.get_children():
		child.queue_free()
	allOptions.clear()
	
	var chosenAlready:Array[listOption] = []
	
	for i:int in range(2):
		var option:listOption  = allAvaliableOptions.pick_random()
		
		chosenAlready.append(option)
		allAvaliableOptions.erase(option)
		
		option = option.duplicate()
		
		self.add_child(option)
		allAvaliableOptions.erase(option)
		
		option.changeWeight = %ChangeWeight
		option.addSectionObject = %AddSectionScene
		option.sectionsPosition = %newSectionPosition.global_position
		option.changeStrength = %BoostStrength;
		
		var checkBox := CheckBox.new()
		checkBox.button_down.connect(option.chosen)
		checkBox.set("theme_override_icons/checked_disabled",disabledCross)
		
		option.optionChosen.connect(Lock)
		
		option.add_child(checkBox);
		option.checkBox = checkBox
		option.setUp()
		
		allOptions.append(option)
	
	allAvaliableOptions += chosenAlready
