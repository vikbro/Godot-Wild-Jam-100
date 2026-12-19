extends VBoxContainer

var allAvaliableOptions:Array[listOption] = [
	BoostSection.new(),
	BoostStrength.new(),
	HealPlayerOption.new(),
	ChooseNewSection.new(),
]
@export var numberOfOption:int
@export var disabledCross:Texture2D

var allOptions:Array[listOption] = []

func Lock(choice:listOption):
	for option in allOptions:
		if not choice == option:
			option.Off()

func start() -> void:
	for child in self.get_children():
		child.queue_free()
	allOptions.clear()
	
	for temp in allAvaliableOptions:
		var option:listOption  = temp.duplicate()
		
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
