class_name BoostSection

extends listOption

func setUp():
	checkBox.text = "Boost section size"

func chosen(): 
	changeWeight.shouldWork = true;
	optionChosen.emit(self)
	canEnterBattle = false;
