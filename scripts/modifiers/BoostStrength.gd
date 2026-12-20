class_name BoostStrength

extends listOption

func setUp():
	checkBox.text = "Boost section strength"

func chosen(): 
	Wheel.instance.z_index = 10
	changeStrength.shouldWork = true;
	optionChosen.emit(self)
	canEnterBattle = false;
