class_name BoostStrength

extends listOption

func setUp():
	checkBox.text = "Boost section strength"

func chosen(): 
	changeStrength.shouldWork = true;
	optionChosen.emit(self)
	canEnterBattle = false;
	print("test")
