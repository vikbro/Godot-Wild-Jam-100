class_name BoostStrengthOfSection

extends WheelModifier

@export var amount : float

func SectionChosen(section:Section):
	Wheel.instance.boostSectionStrength(section, amount)
