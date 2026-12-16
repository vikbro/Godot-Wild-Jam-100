class_name HealPlayerOption

extends listOption

func setUp():
	checkBox.text = "Heal"

func chosen():
	Player.instance.stats.heal(20)
	optionChosen.emit(self)
