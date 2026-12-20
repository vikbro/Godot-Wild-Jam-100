class_name Popularity

extends Section

func GetTooltipText():
	return "win if this reaches over 50%"
	
func GetName()->String:
	return "POPULARITY"

func Selected()->bool:
	finished.emit()
	return true
