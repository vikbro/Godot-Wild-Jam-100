class_name Split

extends Section

var strength:int

func GetName()->String:
	return "Split"

func Selected(strength:int)->void:
	Wheel.instance.DoubleSections();
	pass
