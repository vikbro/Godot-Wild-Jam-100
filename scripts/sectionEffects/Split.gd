class_name Split

extends Section

func GetTooltipText():
	return "shatters the wheel and disapears"

func GetName()->String:
	return "Split"

func Selected()->bool:
	Wheel.instance.DoubleSections();
	finished.emit()
	return true
