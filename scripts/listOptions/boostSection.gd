class_name BoostSection

extends listOption

func setUp():
	checkBox.text = "Boost section size"

func chosen():
	Wheel.instance.z_index = 10
	changeWeight.shouldWork = true;
	optionChosen.emit(self)
	canEnterBattle = false;
