class_name BoostWeightOfSection

extends WheelModifier

@export var amount : float

func SectionChosen(section:Section):
	Wheel.instance.boostSection(section, amount)
