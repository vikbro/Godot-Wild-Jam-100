class_name ChooseNewSection

extends listOption

func setUp():
	checkBox.text = "Choose new wheel section"

func chosen():
	print("try choose")
	addSectionObject.global_position = sectionsPosition
	optionChosen.emit(self)
	canEnterBattle = false
